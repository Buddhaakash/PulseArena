import 'package:material_ui/material_ui.dart';

import '../models/quiz.dart';

/// App-wide session state. Screens can listen through [SessionScope].
class SessionController extends ChangeNotifier {
  SessionController._();
  static final instance = SessionController._();

  String _roomId = '';
  String _playerId = '';
  bool _isHost = false;
  List<QuizQuestion> _questions = const [];
  List<AnswerRecord> _history = [];
  int _index = 0;
  int _score = 0;
  int _correctCount = 0;

  String get roomId => _roomId;
  String get playerId => _playerId;
  bool get isHost => _isHost;
  List<QuizQuestion> get questions => _questions;
  List<AnswerRecord> get history => List.unmodifiable(_history);
  int get index => _index;
  int get score => _score;
  int get correctCount => _correctCount;

  set roomId(String value) {
    _roomId = value;
    notifyListeners();
  }

  set playerId(String value) {
    _playerId = value;
    notifyListeners();
  }

  set isHost(bool value) {
    _isHost = value;
    notifyListeners();
  }

  set questions(List<QuizQuestion> value) {
    _questions = List.unmodifiable(value);
    notifyListeners();
  }

  set index(int value) {
    _index = value;
    notifyListeners();
  }

  set score(int value) {
    _score = value;
    notifyListeners();
  }

  set correctCount(int value) {
    _correctCount = value;
    notifyListeners();
  }

  void addAnswer(AnswerRecord answer) {
    _history.add(answer);
    notifyListeners();
  }

  void resetRound() {
    _index = 0;
    _score = 0;
    _correctCount = 0;
    _history = [];
    notifyListeners();
  }
}

class SessionScope extends InheritedNotifier<SessionController> {
  SessionScope({super.key, required super.child})
    : super(notifier: SessionController.instance);

  static SessionController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SessionScope>()?.notifier;
}
