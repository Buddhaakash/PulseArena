import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'game_rules.dart';

/// Room, quiz, scoring, and live pulse operations for PulseArena.
class RoomEndpoint extends Endpoint {
  static const _roomCodeAlphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  static const _allowedReactions = {'👍', '🔥', '😴', '❓'};
  static final _random = Random.secure();

  /// Creates a room and returns the private host token needed for controls.
  Future<RoomCredentials> createRoom(Session session) async {
    for (var attempt = 0; attempt < 10; attempt++) {
      final code = _newRoomCode();
      final existing = await Room.db.findFirstRow(
        session,
        where: (row) => row.code.equals(code),
      );
      if (existing != null) continue;

      final room = await Room.db.insertRow(
        session,
        Room(
          code: code,
          status: 'lobby',
          hostToken: _newToken(),
        ),
      );
      return RoomCredentials(code: room.code, hostToken: room.hostToken);
    }

    throw ArenaException(
      code: 'room_creation_failed',
      message: 'Could not reserve a room code. Please try again.',
    );
  }

  /// Adds a player to an open room and returns the private player token.
  Future<PlayerCredentials> joinRoom(
    Session session,
    String code,
    String name,
  ) async {
    final room = await _requireRoom(session, code);
    if (room.status == 'finished') {
      throw ArenaException(
        code: 'room_finished',
        message: 'This room has already finished.',
      );
    }

    final normalizedName = name.trim();
    if (normalizedName.isEmpty || normalizedName.length > 24) {
      throw ArenaException(
        code: 'invalid_name',
        message: 'Player names must be between 1 and 24 characters.',
      );
    }

    final players = await Player.db.find(
      session,
      where: (row) => row.roomId.equals(room.id!),
    );
    if (players.any(
      (player) => player.name.toLowerCase() == normalizedName.toLowerCase(),
    )) {
      throw ArenaException(
        code: 'name_taken',
        message: 'That name is already being used in this room.',
      );
    }

    final player = await Player.db.insertRow(
      session,
      Player(
        roomId: room.id!,
        name: normalizedName,
        sessionToken: _newToken(),
      ),
    );
    await _broadcast(
      session,
      room.code,
      'playerJoined',
      {'playerId': player.id, 'name': player.name},
    );

    return PlayerCredentials(
      playerId: player.id!,
      name: player.name,
      playerToken: player.sessionToken,
    );
  }

  /// Replaces the quiz questions while the room is still in the lobby.
  Future<void> addQuestions(
    Session session,
    String code,
    String hostToken,
    List<QuestionInput> questions,
  ) async {
    final room = await _requireHost(session, code, hostToken);
    if (room.status != 'lobby') {
      throw ArenaException(
        code: 'quiz_already_started',
        message:
            'Questions can only be changed while the room is in the lobby.',
      );
    }
    if (questions.isEmpty || questions.length > 50) {
      throw ArenaException(
        code: 'invalid_question_count',
        message: 'A quiz must contain between 1 and 50 questions.',
      );
    }

    for (final question in questions) {
      if (question.prompt.trim().isEmpty || question.prompt.length > 500) {
        throw ArenaException(
          code: 'invalid_question',
          message: 'Question text must be between 1 and 500 characters.',
        );
      }
      if (question.options.length < 2 || question.options.length > 6) {
        throw ArenaException(
          code: 'invalid_options',
          message: 'Each question must have between 2 and 6 answer options.',
        );
      }
      if (question.options.any((option) => option.trim().isEmpty) ||
          question.correctIndex < 0 ||
          question.correctIndex >= question.options.length) {
        throw ArenaException(
          code: 'invalid_answer',
          message:
              'Each question needs a valid correct answer and non-empty options.',
        );
      }
      if (question.durationSeconds < 5 || question.durationSeconds > 120) {
        throw ArenaException(
          code: 'invalid_duration',
          message: 'Question duration must be between 5 and 120 seconds.',
        );
      }
    }

    await session.db.transaction((transaction) async {
      await QuizQuestion.db.deleteWhere(
        session,
        where: (row) => row.roomId.equals(room.id!),
        transaction: transaction,
      );
      await QuizQuestion.db.insert(
        session,
        [
          for (var index = 0; index < questions.length; index++)
            QuizQuestion(
              roomId: room.id!,
              questionIndex: index,
              prompt: questions[index].prompt.trim(),
              options: questions[index].options
                  .map((option) => option.trim())
                  .toList(),
              correctIndex: questions[index].correctIndex,
              durationSeconds: questions[index].durationSeconds,
            ),
        ],
        transaction: transaction,
      );
    });
  }

  /// Starts quiz mode for a room with at least one question.
  Future<void> startQuiz(
    Session session,
    String code,
    String hostToken,
  ) async {
    final room = await _requireHost(session, code, hostToken);
    if (room.status != 'lobby' && room.status != 'pulse') {
      throw ArenaException(
        code: 'invalid_room_state',
        message: 'The quiz can only start from the lobby or pulse mode.',
      );
    }
    final questionCount = await QuizQuestion.db.count(
      session,
      where: (row) => row.roomId.equals(room.id!),
    );
    if (questionCount == 0) {
      throw ArenaException(
        code: 'quiz_empty',
        message: 'Add at least one question before starting the quiz.',
      );
    }

    await PulseVote.db.deleteWhere(
      session,
      where: (row) => row.roomId.equals(room.id!),
    );
    room.status = 'quiz';
    room.currentQuestionIndex = null;
    room.questionStartedAt = null;
    room.pulsePrompt = null;
    await Room.db.updateRow(session, room);
    await _broadcast(session, room.code, 'quizStarted', {});
  }

  /// Starts a question and broadcasts only its public fields.
  Future<QuizQuestionView> startQuestion(
    Session session,
    String code,
    String hostToken,
    int questionIndex,
  ) async {
    final room = await _requireHost(session, code, hostToken);
    if (room.status != 'quiz') {
      throw ArenaException(
        code: 'invalid_room_state',
        message: 'Questions can only start while the room is in quiz mode.',
      );
    }
    final question = await _requireQuestion(session, room.id!, questionIndex);
    room.currentQuestionIndex = questionIndex;
    room.questionStartedAt = DateTime.now().toUtc();
    await Room.db.updateRow(session, room);

    final view = _toQuestionView(question);
    await _broadcast(session, room.code, 'questionStarted', {
      'index': view.questionIndex,
      'text': view.prompt,
      'options': view.options,
      'durationSec': view.durationSeconds,
    });
    return view;
  }

  /// Records one answer per player and question; scoring uses server time.
  Future<AnswerResult> submitAnswer(
    Session session,
    String code,
    String playerToken,
    int choice,
  ) async {
    // Lock the room so concurrent submissions cannot overwrite scores or
    // insert duplicate answers, even across server instances.
    final (result, roomCode) = await session.db.transaction((
      transaction,
    ) async {
      final room = await _requireRoom(
        session,
        code,
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      final player = await _requirePlayer(
        session,
        room,
        playerToken,
        transaction: transaction,
      );
      final questionIndex = room.currentQuestionIndex;
      final startedAt = room.questionStartedAt;
      if (room.status != 'quiz' || questionIndex == null || startedAt == null) {
        throw ArenaException(
          code: 'no_active_question',
          message: 'There is no active question to answer.',
        );
      }

      final question = await _requireQuestion(
        session,
        room.id!,
        questionIndex,
        transaction: transaction,
      );
      if (choice < 0 || choice >= question.options.length) {
        throw ArenaException(
          code: 'invalid_choice',
          message: 'Choose one of the available answer options.',
        );
      }

      final elapsedMs = DateTime.now()
          .toUtc()
          .difference(startedAt)
          .inMilliseconds;
      if (!GameRules.isWithinTime(
        elapsedMs: elapsedMs,
        durationSeconds: question.durationSeconds,
      )) {
        throw ArenaException(
          code: 'question_closed',
          message: 'The time to answer this question has expired.',
        );
      }

      final previousAnswer = await Answer.db.findFirstRow(
        session,
        where: (row) =>
            row.roomId.equals(room.id!) &
            row.playerId.equals(player.id!) &
            row.questionIndex.equals(questionIndex),
        transaction: transaction,
      );
      if (previousAnswer != null) {
        throw ArenaException(
          code: 'answer_already_submitted',
          message: 'You have already answered this question.',
        );
      }

      final isCorrect = choice == question.correctIndex;
      final points = GameRules.score(correct: isCorrect, elapsedMs: elapsedMs);
      await Answer.db.insertRow(
        session,
        Answer(
          roomId: room.id!,
          playerId: player.id!,
          questionIndex: questionIndex,
          choice: choice,
          isCorrect: isCorrect,
          points: points,
          answeredAtMs: elapsedMs,
        ),
        transaction: transaction,
      );
      player.score += points;
      final updatedPlayer = await Player.db.updateRow(
        session,
        player,
        transaction: transaction,
      );
      return (
        AnswerResult(
          isCorrect: isCorrect,
          points: points,
          totalScore: updatedPlayer.score,
        ),
        room.code,
      );
    });

    final leaderboard = await getLeaderboard(session, roomCode);
    await _broadcast(session, roomCode, 'scoreUpdate', {
      'leaderboard': leaderboard
          .map(
            (entry) => {
              'playerId': entry.id,
              'name': entry.name,
              'score': entry.score,
            },
          )
          .toList(),
    });
    return result;
  }

  /// Ends the current question and reveals its correct option to the room.
  Future<void> endQuestion(
    Session session,
    String code,
    String hostToken,
  ) async {
    final room = await _requireHost(session, code, hostToken);
    final questionIndex = room.currentQuestionIndex;
    if (room.status != 'quiz' ||
        questionIndex == null ||
        room.questionStartedAt == null) {
      throw ArenaException(
        code: 'no_active_question',
        message: 'There is no active question to end.',
      );
    }
    final question = await _requireQuestion(session, room.id!, questionIndex);
    room.questionStartedAt = null;
    await Room.db.updateRow(session, room);
    await _broadcast(session, room.code, 'questionEnded', {
      'index': questionIndex,
      'correctIndex': question.correctIndex,
    });
  }

  /// Returns players ordered by score, with ties resolved by earlier player id.
  Future<List<PlayerInfo>> getLeaderboard(Session session, String code) async {
    final room = await _requireRoom(session, code);
    final players = await Player.db.find(
      session,
      where: (row) => row.roomId.equals(room.id!),
      orderByList: (row) => [row.score.desc(), row.id.asc()],
    );
    return players.map(_toPlayerInfo).toList();
  }

  /// Switches a room to pulse mode and resets its previous reactions.
  Future<void> startPulse(
    Session session,
    String code,
    String hostToken,
    String prompt,
  ) async {
    final room = await _requireHost(session, code, hostToken);
    final normalizedPrompt = prompt.trim();
    if (normalizedPrompt.isEmpty || normalizedPrompt.length > 200) {
      throw ArenaException(
        code: 'invalid_prompt',
        message: 'The pulse prompt must be between 1 and 200 characters.',
      );
    }
    if (room.status == 'finished') {
      throw ArenaException(
        code: 'room_finished',
        message: 'This room has already finished.',
      );
    }

    await PulseVote.db.deleteWhere(
      session,
      where: (row) => row.roomId.equals(room.id!),
    );
    room.status = 'pulse';
    room.pulsePrompt = normalizedPrompt;
    room.currentQuestionIndex = null;
    room.questionStartedAt = null;
    await Room.db.updateRow(session, room);
    await _broadcast(session, room.code, 'pulseStarted', {
      'prompt': normalizedPrompt,
      'counts': await _getPulseCounts(session, room.id!),
    });
  }

  /// Stores each player's current reaction and broadcasts the aggregate.
  Future<void> sendPulse(
    Session session,
    String code,
    String playerToken,
    String emoji,
  ) async {
    final room = await _requireRoom(session, code);
    final player = await _requirePlayer(session, room, playerToken);
    if (room.status != 'pulse') {
      throw ArenaException(
        code: 'pulse_not_active',
        message: 'The host has not started a pulse prompt.',
      );
    }
    if (!_allowedReactions.contains(emoji)) {
      throw ArenaException(
        code: 'invalid_reaction',
        message: 'Choose one of the supported reactions.',
      );
    }

    await PulseVote.db.upsertRow(
      session,
      PulseVote(roomId: room.id!, playerId: player.id!, emoji: emoji),
      conflictColumns: (row) => [row.roomId, row.playerId],
      updateColumns: (row) => [row.emoji],
    );

    await _broadcast(session, room.code, 'pulse', {
      'emoji': emoji,
      'counts': await _getPulseCounts(session, room.id!),
    });
  }

  /// Finishes the room and broadcasts its final leaderboard.
  Future<void> endRoom(
    Session session,
    String code,
    String hostToken,
  ) async {
    final room = await _requireHost(session, code, hostToken);
    room.status = 'finished';
    room.questionStartedAt = null;
    await Room.db.updateRow(session, room);
    final leaderboard = await getLeaderboard(session, room.code);
    await _broadcast(session, room.code, 'finished', {
      'winner': leaderboard.isEmpty ? null : leaderboard.first.name,
      'leaderboard': leaderboard
          .map(
            (entry) => {
              'playerId': entry.id,
              'name': entry.name,
              'score': entry.score,
            },
          )
          .toList(),
    });
  }

  /// Returns a snapshot so new and reconnected clients can catch up.
  Future<RoomState> getRoomState(Session session, String code) async {
    final room = await _requireRoom(session, code);
    final players = await Player.db.find(
      session,
      where: (row) => row.roomId.equals(room.id!),
      orderBy: (row) => row.id.asc(),
    );
    QuizQuestionView? currentQuestion;
    int? revealedCorrectIndex;
    if (room.currentQuestionIndex != null) {
      final questionIndex = room.currentQuestionIndex!;
      final question = await _requireQuestion(session, room.id!, questionIndex);
      currentQuestion = _toQuestionView(question);
      if (room.questionStartedAt == null) {
        revealedCorrectIndex = question.correctIndex;
      }
    }

    return RoomState(
      code: room.code,
      status: room.status,
      currentQuestionIndex: room.currentQuestionIndex,
      pulsePrompt: room.pulsePrompt,
      players: players.map(_toPlayerInfo).toList(),
      currentQuestion: currentQuestion,
      questionActive: room.questionStartedAt != null,
      revealedCorrectIndex: revealedCorrectIndex,
      pulseCounts: await _getPulseCounts(session, room.id!),
    );
  }

  /// Streams room events; clients should fetch [getRoomState] after connecting.
  Stream<RoomEvent> watchRoom(Session session, String code) async* {
    final room = await _requireRoom(session, code);
    yield* session.messages.createStream<RoomEvent>(_channel(room.code));
  }

  Future<Room> _requireRoom(
    Session session,
    String code, {
    Transaction? transaction,
    LockMode? lockMode,
  }) async {
    final normalizedCode = code.trim().toUpperCase();
    if (normalizedCode.length != 5 ||
        normalizedCode
            .split('')
            .any((character) => !_roomCodeAlphabet.contains(character))) {
      throw ArenaException(
        code: 'invalid_room_code',
        message: 'Enter a valid 5-character room code.',
      );
    }
    final room = await Room.db.findFirstRow(
      session,
      where: (row) => row.code.equals(normalizedCode),
      transaction: transaction,
      lockMode: lockMode,
    );
    if (room == null) {
      throw ArenaException(
        code: 'room_not_found',
        message: 'No room was found with that code.',
      );
    }
    return room;
  }

  Future<Room> _requireHost(
    Session session,
    String code,
    String hostToken,
  ) async {
    final room = await _requireRoom(session, code);
    if (hostToken.isEmpty || hostToken != room.hostToken) {
      throw ArenaException(
        code: 'host_access_denied',
        message: 'A valid host token is required for this action.',
      );
    }
    return room;
  }

  Future<Player> _requirePlayer(
    Session session,
    Room room,
    String playerToken, {
    Transaction? transaction,
  }) async {
    if (playerToken.isEmpty) {
      throw ArenaException(
        code: 'player_access_denied',
        message: 'A valid player token is required for this action.',
      );
    }
    final player = await Player.db.findFirstRow(
      session,
      where: (row) => row.sessionToken.equals(playerToken),
      transaction: transaction,
    );
    if (player == null || player.roomId != room.id) {
      throw ArenaException(
        code: 'player_access_denied',
        message: 'A valid player token for this room is required.',
      );
    }
    return player;
  }

  Future<QuizQuestion> _requireQuestion(
    Session session,
    int roomId,
    int questionIndex, {
    Transaction? transaction,
  }) async {
    final question = await QuizQuestion.db.findFirstRow(
      session,
      where: (row) =>
          row.roomId.equals(roomId) & row.questionIndex.equals(questionIndex),
      transaction: transaction,
    );
    if (question == null) {
      throw ArenaException(
        code: 'question_not_found',
        message: 'No question exists at that position.',
      );
    }
    return question;
  }

  Future<Map<String, int>> _getPulseCounts(Session session, int roomId) async {
    final votes = await PulseVote.db.find(
      session,
      where: (row) => row.roomId.equals(roomId),
    );
    final counts = <String, int>{
      for (final reaction in _allowedReactions) reaction: 0,
    };
    for (final vote in votes) {
      counts[vote.emoji] = (counts[vote.emoji] ?? 0) + 1;
    }
    return counts;
  }

  PlayerInfo _toPlayerInfo(Player player) => PlayerInfo(
    id: player.id!,
    name: player.name,
    score: player.score,
  );

  QuizQuestionView _toQuestionView(QuizQuestion question) => QuizQuestionView(
    questionIndex: question.questionIndex,
    prompt: question.prompt,
    options: question.options,
    durationSeconds: question.durationSeconds,
  );

  String _newRoomCode() => List.generate(
    5,
    (_) => _roomCodeAlphabet[_random.nextInt(_roomCodeAlphabet.length)],
  ).join();

  String _newToken() => base64UrlEncode(
    List<int>.generate(32, (_) => _random.nextInt(256)),
  ).replaceAll('=', '');

  String _channel(String code) => 'room-${code.toUpperCase()}';

  Future<void> _broadcast(
    Session session,
    String code,
    String type,
    Map<String, Object?> payload,
  ) async {
    await session.messages.postMessage(
      _channel(code),
      RoomEvent(type: type, payload: jsonEncode(payload)),
    );
  }
}
