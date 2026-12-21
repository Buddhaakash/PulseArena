/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

@_isc.immutable
abstract class PlayerCredentials
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const PlayerCredentials._({
    required this.playerId,
    required this.name,
    required this.playerToken,
  });

  const factory PlayerCredentials({
    required int playerId,
    required String name,
    required String playerToken,
  }) = _PlayerCredentialsImpl;

  factory PlayerCredentials.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerCredentials(
      playerId: jsonSerialization['playerId'] as int,
      name: jsonSerialization['name'] as String,
      playerToken: jsonSerialization['playerToken'] as String,
    );
  }

  final int playerId;

  final String name;

  final String playerToken;

  /// Returns a shallow copy of this [PlayerCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlayerCredentials copyWith({
    int? playerId,
    String? name,
    String? playerToken,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is PlayerCredentials &&
            (identical(
                  other.playerId,
                  playerId,
                ) ||
                other.playerId == playerId) &&
            (identical(
                  other.name,
                  name,
                ) ||
                other.name == name) &&
            (identical(
                  other.playerToken,
                  playerToken,
                ) ||
                other.playerToken == playerToken);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      playerId,
      name,
      playerToken,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerCredentials',
      'playerId': playerId,
      'name': name,
      'playerToken': playerToken,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayerCredentials',
      'playerId': playerId,
      'name': name,
      'playerToken': playerToken,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlayerCredentialsImpl extends PlayerCredentials {
  const _PlayerCredentialsImpl({
    required int playerId,
    required String name,
    required String playerToken,
  }) : super._(
         playerId: playerId,
         name: name,
         playerToken: playerToken,
       );

  /// Returns a shallow copy of this [PlayerCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlayerCredentials copyWith({
    int? playerId,
    String? name,
    String? playerToken,
  }) {
    return PlayerCredentials(
      playerId: playerId ?? this.playerId,
      name: name ?? this.name,
      playerToken: playerToken ?? this.playerToken,
    );
  }
}
