import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulsearena_client/pulsearena_client.dart' as pod;
import 'package:pulsearena/arena_session.dart';
import 'package:pulsearena/main.dart';

class FakeArenaApi implements ArenaApi {
  final events = StreamController<pod.RoomEvent>.broadcast();
  List<pod.QuestionInput> questions = [];
  pod.RoomState state = const pod.RoomState(
    code: 'K7M2P',
    status: 'lobby',
    players: [],
    questionActive: false,
    pulseCounts: {},
  );

  void update(pod.RoomState next) {
    state = next;
    events.add(const pod.RoomEvent(type: 'update', payload: '{}'));
  }

  @override
  Future<pod.RoomCredentials> createRoom() async =>
      const pod.RoomCredentials(code: 'K7M2P', hostToken: 'host-secret');
  @override
  Future<void> addQuestions(
    String code,
    String token,
    List<pod.QuestionInput> questions,
  ) async {
    this.questions = questions;
  }

  @override
  Future<pod.PlayerCredentials> joinRoom(String code, String name) async {
    update(
      state.copyWith(
        players: [
          ...state.players,
          pod.PlayerInfo(id: 1, name: name, score: 0),
        ],
      ),
    );
    return pod.PlayerCredentials(
      playerId: 1,
      name: name,
      playerToken: 'player-secret',
    );
  }

  @override
  Future<void> startQuiz(String code, String token) async =>
      update(state.copyWith(status: 'quiz'));
  @override
  Future<void> startQuestion(String code, String token, int index) async {
    final q = questions[index];
    update(
      state.copyWith(
        currentQuestionIndex: index,
        questionActive: true,
        currentQuestion: pod.QuizQuestionView(
          questionIndex: index,
          prompt: q.prompt,
          options: q.options,
          durationSeconds: q.durationSeconds,
        ),
      ),
    );
  }

  @override
  Future<void> endQuestion(String code, String token) async =>
      update(state.copyWith(questionActive: false));
  @override
  Future<pod.AnswerResult> submitAnswer(
    String code,
    String token,
    int choice,
  ) async {
    update(
      state.copyWith(
        players: [const pod.PlayerInfo(id: 1, name: 'Alex', score: 900)],
      ),
    );
    return const pod.AnswerResult(
      isCorrect: true,
      points: 900,
      totalScore: 900,
    );
  }

  @override
  Future<void> startPulse(String code, String token, String prompt) async =>
      update(state.copyWith(status: 'pulse', pulsePrompt: prompt));
  @override
  Future<void> sendPulse(String code, String token, String emoji) async =>
      update(state.copyWith(pulseCounts: {emoji: 1}));
  @override
  Future<void> endRoom(String code, String token) async =>
      update(state.copyWith(status: 'finished'));
  @override
  Future<pod.RoomState> getRoomState(String code) async => state;
  @override
  Stream<pod.RoomEvent> watchRoom(String code) => events.stream;
  @override
  void close() {}
}

void main() {
  testWidgets(
    'joined players see waiting guidance and can answer when host starts',
    (
      tester,
    ) async {
      final api = FakeArenaApi();
      final host = ArenaSession(api);
      final player = ArenaSession(api);
      await host.createRoom([
        const pod.QuestionInput(
          prompt: '2 + 2?',
          options: ['3', '4'],
          correctIndex: 1,
          durationSeconds: 30,
        ),
      ]);
      await player.joinRoom('K7M2P', 'Alex');
      await tester.pumpWidget(
        PulseArenaApp(key: const ValueKey('host'), session: host),
      );
      expect(find.text('Start quiz'), findsOneWidget);
      await tester.pumpWidget(
        PulseArenaApp(key: const ValueKey('player'), session: player),
      );
      expect(find.textContaining('Waiting for the host'), findsOneWidget);
      expect(find.text('Start quiz'), findsNothing);

      await host.startQuiz();
      await tester.pump();
      await tester.pump();
      expect(find.text('2 + 2?'), findsOneWidget);
      await tester.tap(find.text('4'));
      await tester.pump();
      await tester.pump();
      expect(find.text('Correct! +900 points'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      host.dispose();
      player.dispose();
      await api.events.close();
    },
  );

  testWidgets('home opens host setup and join form', (tester) async {
    final session = ArenaSession(FakeArenaApi());
    await tester.pumpWidget(PulseArenaApp(session: session));
    expect(find.text('Create room'), findsOneWidget);
    await tester.tap(find.text('Create room'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Set up quiz'), findsOneWidget);
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Join room'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Room code'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    session.dispose();
  });

  test('host and player receive room, quiz and pulse updates', () async {
    final api = FakeArenaApi();
    final host = ArenaSession(api);
    final player = ArenaSession(api);
    expect(
      await host.createRoom([
        const pod.QuestionInput(
          prompt: '2 + 2?',
          options: ['3', '4'],
          correctIndex: 1,
          durationSeconds: 30,
        ),
      ]),
      isTrue,
    );
    expect(await player.joinRoom('k7m2p', 'Alex'), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(host.room!.players.single.name, 'Alex');
    expect(await host.startQuiz(), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(player.room!.currentQuestion!.prompt, '2 + 2?');
    expect(await player.submitAnswer(1), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(host.room!.players.single.score, 900);
    expect(await host.startPulse('How is it?'), isTrue);
    expect(await player.sendPulse('🔥'), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(host.room!.pulseCounts['🔥'], 1);
    expect(await host.endRoom(), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(player.room!.status, 'finished');
    host.dispose();
    player.dispose();
    await api.events.close();
  });
}
