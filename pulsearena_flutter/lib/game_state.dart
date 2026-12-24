import 'models/quiz.dart';
import 'providers/session_provider.dart';

/// Compatibility accessors for screens using the shared session controller.
class GameState {
  static SessionController get _session => SessionController.instance;
  static String get roomId => _session.roomId;
  static set roomId(String value) => _session.roomId = value;
  static String get playerId => _session.playerId;
  static set playerId(String value) => _session.playerId = value;
  static bool get isHost => _session.isHost;
  static set isHost(bool value) => _session.isHost = value;
  static List<QuizQuestion> get questions => _session.questions;
  static set questions(List<QuizQuestion> value) => _session.questions = value;
  static List<AnswerRecord> get history => _session.history;
  static set history(List<AnswerRecord> value) {
    _session.resetRound();
    for (final answer in value) {
      _session.addAnswer(answer);
    }
  }

  static int get index => _session.index;
  static set index(int value) => _session.index = value;
  static int get score => _session.score;
  static set score(int value) => _session.score = value;
  static int get correctCount => _session.correctCount;
  static set correctCount(int value) => _session.correctCount = value;
  static int get total => questions.length;
  static void addAnswer(AnswerRecord answer) => _session.addAnswer(answer);
  static void reset() => _session.resetRound();
}
