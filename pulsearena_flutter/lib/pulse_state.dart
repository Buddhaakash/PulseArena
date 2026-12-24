/// A standard four-point mood check, ordered from low to high.
class MoodCheck {
  static const question = 'How is the crowd feeling?';
  static const options = ['😟', '😐', '🙂', '🤩'];
  static const labels = ['Concerned', 'Neutral', 'Good', 'Excited'];

  static bool matches(List<String> values) =>
      values.length == options.length &&
      List.generate(
        values.length,
        (i) => values[i] == options[i],
      ).every((v) => v);
}

class PulseState {
  final String id;
  final String question;
  final List<String> options;
  final List<int> counts;
  final bool isOpen;
  final int? myVote;

  const PulseState({
    required this.id,
    required this.question,
    required this.options,
    required this.counts,
    required this.isOpen,
    required this.myVote,
  });

  int get totalVotes => counts.fold(0, (sum, n) => sum + n);
  bool get isMood => MoodCheck.matches(options);
  double get moodLevel {
    if (!isMood || totalVotes == 0) return 0;
    var weighted = 0;
    for (var i = 0; i < counts.length; i++) {
      weighted += i * counts[i];
    }
    return weighted / (totalVotes * (counts.length - 1));
  }

  factory PulseState.fromJson(Map<String, dynamic> json) => PulseState(
    id: json['id'] as String,
    question: json['question'] as String,
    options: (json['options'] as List).cast<String>(),
    counts: (json['counts'] as List).cast<int>(),
    isOpen: json['isOpen'] as bool,
    myVote: json['myVote'] as int?,
  );
}
