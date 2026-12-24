import 'client.dart';
import 'models/quiz.dart';
import 'models/pulse_state.dart';
import 'models/room_state.dart';
import 'models/student_profile.dart';
import 'models/subject.dart';

class Endpoints {
  static const greeting = '/greeting';
  static const subjects = '/subjects';
  static const student = '/student';
  static const rooms = '/rooms';
  static String room(String id) => '/rooms/$id';
  static String join(String id) => '/rooms/$id/join';
  static String start(String id) => '/rooms/$id/start';
  static String questions(String id) => '/rooms/$id/questions';
  static String answers(String id) => '/rooms/$id/answers';
  static String control(String id) => '/rooms/$id/control';
  static String pulse(String id) => '/rooms/$id/pulse';
  static String vote(String id) => '/rooms/$id/pulse/vote';
  static String closePulse(String id) => '/rooms/$id/pulse/close';
}

class RoomPhase {
  static const lobby = 'lobby';
  static const quiz = 'quiz';
  static const results = 'results';
  static const paused = 'paused';
}

class RoomTicket {
  final String roomId;
  final String playerId;
  const RoomTicket(this.roomId, this.playerId);
}

class ProtocolClient {
  final ServerClient _s;
  ProtocolClient(this._s);

  Future<String> greeting() async =>
      (await _s.get(Endpoints.greeting))['message'] as String;

  // ── Student profile ──

  Future<StudentProfile> fetchProfile() async =>
      StudentProfile.fromJson(await _s.get(Endpoints.student));

  Future<StudentProfile> saveProfile(Map<String, dynamic> changes) async =>
      StudentProfile.fromJson(await _s.put(Endpoints.student, changes));

  // ── Subjects ──

  Future<List<Subject>> fetchSubjects() async {
    final j = await _s.get(Endpoints.subjects);
    return (j['subjects'] as List<dynamic>)
        .map((s) => Subject.fromJson(s as Map<String, dynamic>))
        .toList();
  }

  // ── Rooms ──

  Future<RoomTicket> createRoom(List<String> topics, String name) async {
    final j = await _s.post(Endpoints.rooms, {'topics': topics, 'name': name});
    return RoomTicket(j['roomId'] as String, j['playerId'] as String);
  }

  Future<String> joinRoom(String roomId, String name) async {
    final j = await _s.post(Endpoints.join(roomId), {'name': name});
    return j['playerId'] as String;
  }

  Future<RoomState> fetchRoom(String roomId) async =>
      RoomState.fromJson(await _s.get(Endpoints.room(roomId)));

  Future<void> startQuiz(String roomId, String playerId) async {
    await _s.post(Endpoints.start(roomId), {'playerId': playerId});
  }

  Future<void> controlQuiz(
    String roomId,
    String playerId,
    String action,
  ) async {
    await _s.post(Endpoints.control(roomId), {
      'playerId': playerId,
      'action': action,
    });
  }

  Future<PulseState?> fetchPulse(String roomId, String playerId) async {
    final j = await _s.get(
      '${Endpoints.pulse(roomId)}?playerId=${Uri.encodeQueryComponent(playerId)}',
    );
    final poll = j['poll'];
    return poll == null
        ? null
        : PulseState.fromJson(poll as Map<String, dynamic>);
  }

  Future<void> createPulse(
    String roomId,
    String playerId,
    String question,
    List<String> options,
  ) async {
    await _s.post(Endpoints.pulse(roomId), {
      'playerId': playerId,
      'question': question,
      'options': options,
    });
  }

  Future<void> votePulse(
    String roomId,
    String playerId,
    String pollId,
    int choice,
  ) async {
    await _s.post(Endpoints.vote(roomId), {
      'playerId': playerId,
      'pollId': pollId,
      'choice': choice,
    });
  }

  Future<void> closePulse(String roomId, String playerId, String pollId) async {
    await _s.post(Endpoints.closePulse(roomId), {
      'playerId': playerId,
      'pollId': pollId,
    });
  }

  Future<List<QuizQuestion>> fetchQuestions(String roomId) async {
    final j = await _s.get(Endpoints.questions(roomId));
    return (j['questions'] as List<dynamic>)
        .map((q) => QuizQuestion.fromJson(q as Map<String, dynamic>))
        .toList();
  }

  // choice = -1 means time ran out.
  Future<AnswerResult> submitAnswer(
    String roomId,
    String playerId,
    int questionIndex,
    int choice,
  ) async {
    final j = await _s.post(Endpoints.answers(roomId), {
      'playerId': playerId,
      'questionIndex': questionIndex,
      'choice': choice,
    });
    return AnswerResult.fromJson(j);
  }
}

final ProtocolClient kProtocol = ProtocolClient(ServerClient.instance);
