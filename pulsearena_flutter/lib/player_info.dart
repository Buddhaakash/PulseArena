class PlayerInfo {
  final String id;
  final String name;
  final int score;
  final bool isBot;
  const PlayerInfo({
    required this.id,
    required this.name,
    required this.score,
    required this.isBot,
  });

  factory PlayerInfo.fromJson(Map<String, dynamic> j) => PlayerInfo(
    id: j['id'] as String,
    name: j['name'] as String,
    score: j['score'] as int? ?? 0,
    isBot: j['isBot'] as bool? ?? false,
  );
}
