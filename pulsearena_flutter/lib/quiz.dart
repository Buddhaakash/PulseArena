class QuizQuestion {
  final String text;
  final List<String> options;
  const QuizQuestion(this.text, this.options);

  factory QuizQuestion.fromJson(Map<String, dynamic> j) => QuizQuestion(
    j['text'] as String,
    (j['options'] as List<dynamic>).cast<String>(),
  );
}

class AnswerResult {
  final bool correct;
  final int correctIndex;
  final int points;
  final int score;
  final String explanation;
  const AnswerResult({
    required this.correct,
    required this.correctIndex,
    required this.points,
    required this.score,
    required this.explanation,
  });

  factory AnswerResult.fromJson(Map<String, dynamic> j) => AnswerResult(
    correct: j['correct'] as bool,
    correctIndex: j['correctIndex'] as int,
    points: j['points'] as int,
    score: j['score'] as int,
    explanation: j['explanation'] as String? ?? '',
  );
}

// One answered question, kept for the result and review screens.
class AnswerRecord {
  final String question;
  final List<String> options;
  final int choice; // -1 = time ran out
  final int correctIndex;
  final int points;
  final String explanation;

  const AnswerRecord({
    required this.question,
    required this.options,
    required this.choice,
    required this.correctIndex,
    required this.points,
    required this.explanation,
  });

  bool get correct => choice == correctIndex;
  bool get timedOut => choice == -1;
}
