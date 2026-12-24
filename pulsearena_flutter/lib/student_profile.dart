class StudentProfile {
  final String name;
  final String college;
  final String branch;
  final String email;
  final int year;
  final int quizzesPlayed;
  final int bestScore;

  const StudentProfile({
    required this.name,
    required this.college,
    required this.branch,
    required this.email,
    required this.year,
    required this.quizzesPlayed,
    required this.bestScore,
  });

  factory StudentProfile.fromJson(Map<String, dynamic> j) => StudentProfile(
    name: j['name'] as String? ?? '',
    college: j['college'] as String? ?? '',
    branch: j['branch'] as String? ?? '',
    email: j['email'] as String? ?? '',
    year: j['year'] as int? ?? 1,
    quizzesPlayed: j['quizzesPlayed'] as int? ?? 0,
    bestScore: j['bestScore'] as int? ?? 0,
  );

  String get initials {
    final words = name.trim().split(' ').where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return '?';
    return words.take(2).map((w) => w[0]).join().toUpperCase();
  }
}
