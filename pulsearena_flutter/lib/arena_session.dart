import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:pulsearena_client/pulsearena_client.dart' as pod;

const arenaServerUrl = String.fromEnvironment(
  'SERVER_URL',
  defaultValue: 'https://pulsearena.api.serverpod.space/',
);

/// The generated client owns HTTP and WebSocket communication with Serverpod.
abstract interface class ArenaApi {
  Future<pod.RoomCredentials> createRoom();
  Future<pod.PlayerCredentials> joinRoom(String code, String name);
  Future<void> addQuestions(
    String code,
    String token,
    List<pod.QuestionInput> questions,
  );
  Future<void> startQuiz(String code, String token);
  Future<void> startQuestion(String code, String token, int index);
  Future<void> endQuestion(String code, String token);
  Future<pod.AnswerResult> submitAnswer(String code, String token, int choice);
  Future<void> startPulse(String code, String token, String prompt);
  Future<void> sendPulse(String code, String token, String emoji);
  Future<void> endRoom(String code, String token);
  Future<pod.RoomState> getRoomState(String code);
  Stream<pod.RoomEvent> watchRoom(String code);
  void close();
}

class ServerpodArenaApi implements ArenaApi {
  ServerpodArenaApi({String url = arenaServerUrl}) : _client = pod.Client(url);

  final pod.Client _client;

  @override
  Future<pod.RoomCredentials> createRoom() => _client.room.createRoom();
  @override
  Future<pod.PlayerCredentials> joinRoom(String code, String name) =>
      _client.room.joinRoom(code, name);
  @override
  Future<void> addQuestions(
    String code,
    String token,
    List<pod.QuestionInput> questions,
  ) => _client.room.addQuestions(code, token, questions);
  @override
  Future<void> startQuiz(String code, String token) =>
      _client.room.startQuiz(code, token);
  @override
  Future<void> startQuestion(String code, String token, int index) async {
    await _client.room.startQuestion(code, token, index);
  }

  @override
  Future<void> endQuestion(String code, String token) =>
      _client.room.endQuestion(code, token);
  @override
  Future<pod.AnswerResult> submitAnswer(
    String code,
    String token,
    int choice,
  ) => _client.room.submitAnswer(code, token, choice);
  @override
  Future<void> startPulse(String code, String token, String prompt) =>
      _client.room.startPulse(code, token, prompt);
  @override
  Future<void> sendPulse(String code, String token, String emoji) =>
      _client.room.sendPulse(code, token, emoji);
  @override
  Future<void> endRoom(String code, String token) =>
      _client.room.endRoom(code, token);
  @override
  Future<pod.RoomState> getRoomState(String code) =>
      _client.room.getRoomState(code);
  @override
  Stream<pod.RoomEvent> watchRoom(String code) => _client.room.watchRoom(code);
  @override
  void close() => _client.close();
}

/// Holds the private credentials on this device and resynchronizes room state
/// from the server after events and reconnections.
class ArenaSession extends ChangeNotifier {
  ArenaSession(this.api);

  final ArenaApi api;
  String? code;
  String? _token;
  bool isHost = false;
  int _questionCount = 0;
  pod.RoomState? room;
  bool busy = false;
  String? error;
  bool connected = false;
  int eventsReceived = 0;
  final Map<int, pod.AnswerResult> answers = {};
  StreamSubscription<pod.RoomEvent>? _subscription;
  Timer? _retry;
  Timer? _resync;
  int _generation = 0;
  int _request = 0;
  bool _disposed = false;

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  Future<bool> _run(Future<void> Function() action) async {
    if (busy) return false;
    busy = true;
    error = null;
    _changed();
    try {
      await action();
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      busy = false;
      _changed();
    }
  }

  Future<bool> createRoom(List<pod.QuestionInput> questions) => _run(() async {
    final created = await api.createRoom();
    await api.addQuestions(created.code, created.hostToken, questions);
    _questionCount = questions.length;
    await _enter(created.code, created.hostToken, host: true);
  });

  Future<bool> joinRoom(String roomCode, String name) => _run(() async {
    final normalized = roomCode.trim().toUpperCase();
    final player = await api.joinRoom(normalized, name.trim());
    await _enter(normalized, player.playerToken, host: false);
  });

  Future<void> _enter(
    String roomCode,
    String token, {
    required bool host,
  }) async {
    _stopListening();
    code = roomCode;
    _token = token;
    isHost = host;
    room = null;
    answers.clear();
    _listen();
    await refresh();
    // Resync occasionally in case an event was missed while connecting.
    _resync = Timer.periodic(
      const Duration(seconds: 20),
      (_) => unawaited(refresh()),
    );
  }

  void _listen() {
    final roomCode = code;
    if (roomCode == null) return;
    final generation = ++_generation;
    _retry?.cancel();
    unawaited(_subscription?.cancel());
    void disconnected() {
      if (generation != _generation || _disposed) return;
      connected = false;
      error = 'Live connection lost. Reconnecting…';
      _changed();
      _retry?.cancel();
      _retry = Timer(const Duration(seconds: 3), () {
        if (generation != _generation || _disposed) return;
        _listen();
        unawaited(refresh());
      });
    }

    _subscription = api
        .watchRoom(roomCode)
        .listen(
          (_) {
            if (generation != _generation) return;
            connected = true;
            eventsReceived++;
            error = null;
            unawaited(refresh());
          },
          onError: (Object _) => disconnected(),
          onDone: disconnected,
        );
    connected = true;
  }

  Future<void> refresh() async {
    final roomCode = code;
    if (roomCode == null) return;
    final request = ++_request;
    try {
      final snapshot = await api.getRoomState(roomCode);
      if (_disposed || request != _request || code != roomCode) return;
      room = snapshot;
      _changed();
    } catch (e) {
      if (_disposed || request != _request || code != roomCode) return;
      error = 'Could not load room: $e';
      _changed();
    }
  }

  Future<bool> startQuiz() => _run(() async {
    await api.startQuiz(code!, _token!);
    await api.startQuestion(code!, _token!, 0);
    await refresh();
  });

  Future<bool> endQuestion() => _run(() async {
    await api.endQuestion(code!, _token!);
    await refresh();
  });

  Future<bool> startFirstQuestion() => _run(() async {
    await api.startQuestion(code!, _token!, 0);
    await refresh();
  });

  bool get hasNextQuestion =>
      (room?.currentQuestionIndex ?? -1) + 1 < _questionCount;

  Future<bool> nextQuestion() => _run(() async {
    await api.startQuestion(
      code!,
      _token!,
      (room!.currentQuestionIndex ?? -1) + 1,
    );
    await refresh();
  });

  Future<bool> submitAnswer(int choice) => _run(() async {
    final index = room!.currentQuestionIndex!;
    final result = await api.submitAnswer(code!, _token!, choice);
    answers[index] = result;
    await refresh();
  });

  Future<bool> startPulse(String prompt) => _run(() async {
    await api.startPulse(code!, _token!, prompt);
    await refresh();
  });

  Future<bool> sendPulse(String emoji) => _run(() async {
    await api.sendPulse(code!, _token!, emoji);
    await refresh();
  });

  Future<bool> endRoom() => _run(() async {
    await api.endRoom(code!, _token!);
    await refresh();
  });

  void _stopListening() {
    ++_generation;
    ++_request;
    _retry?.cancel();
    _resync?.cancel();
    unawaited(_subscription?.cancel());
    _subscription = null;
    connected = false;
    eventsReceived = 0;
  }

  void leave() {
    _stopListening();
    code = null;
    _token = null;
    room = null;
    isHost = false;
    _questionCount = 0;
    answers.clear();
    error = null;
    _changed();
  }

  @override
  void dispose() {
    _disposed = true;
    _stopListening();
    api.close();
    super.dispose();
  }
}
