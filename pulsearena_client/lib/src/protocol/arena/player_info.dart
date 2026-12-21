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
abstract class PlayerInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const PlayerInfo._({
    required this.id,
    required this.name,
    required this.score,
  });

  const factory PlayerInfo({
    required int id,
    required String name,
    required int score,
  }) = _PlayerInfoImpl;

  factory PlayerInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerInfo(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      score: jsonSerialization['score'] as int,
    );
  }

  final int id;

  final String name;

  final int score;

  /// Returns a shallow copy of this [PlayerInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlayerInfo copyWith({
    int? id,
    String? name,
    int? score,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is PlayerInfo &&
            (identical(
                  other.id,
                  id,
                ) ||
                other.id == id) &&
            (identical(
                  other.name,
                  name,
                ) ||
                other.name == name) &&
            (identical(
                  other.score,
                  score,
                ) ||
                other.score == score);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      name,
      score,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerInfo',
      'id': id,
      'name': name,
      'score': score,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayerInfo',
      'id': id,
      'name': name,
      'score': score,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlayerInfoImpl extends PlayerInfo {
  const _PlayerInfoImpl({
    required int id,
    required String name,
    required int score,
  }) : super._(
         id: id,
         name: name,
         score: score,
       );

  /// Returns a shallow copy of this [PlayerInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlayerInfo copyWith({
    int? id,
    String? name,
    int? score,
  }) {
    return PlayerInfo(
      id: id ?? this.id,
      name: name ?? this.name,
      score: score ?? this.score,
    );
  }
}
