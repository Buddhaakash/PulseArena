import 'player_info.dart';

class RoomState {
  final String roomId;
  final String? hostId;
  final String phase;
  final int questionCount;
  final List<PlayerInfo> players;

  const RoomState({
    required this.roomId,
    required this.hostId,
    required this.phase,
    required this.questionCount,
    required this.players,
  });

  factory RoomState.fromJson(Map<String, dynamic> j) => RoomState(
    roomId: j['roomId'] as String,
    hostId: j['hostId'] as String?,
    phase: j['phase'] as String,
    questionCount: j['questionCount'] as int? ?? 0,
    players: (j['players'] as List<dynamic>)
        .map((p) => PlayerInfo.fromJson(p as Map<String, dynamic>))
        .toList(),
  );
}
