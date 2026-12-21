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
abstract class RoomEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const RoomEvent._({
    required this.type,
    required this.payload,
  });

  const factory RoomEvent({
    required String type,
    required String payload,
  }) = _RoomEventImpl;

  factory RoomEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomEvent(
      type: jsonSerialization['type'] as String,
      payload: jsonSerialization['payload'] as String,
    );
  }

  final String type;

  final String payload;

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomEvent copyWith({
    String? type,
    String? payload,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is RoomEvent &&
            (identical(
                  other.type,
                  type,
                ) ||
                other.type == type) &&
            (identical(
                  other.payload,
                  payload,
                ) ||
                other.payload == payload);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      type,
      payload,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomEvent',
      'type': type,
      'payload': payload,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomEvent',
      'type': type,
      'payload': payload,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomEventImpl extends RoomEvent {
  const _RoomEventImpl({
    required String type,
    required String payload,
  }) : super._(
         type: type,
         payload: payload,
       );

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomEvent copyWith({
    String? type,
    String? payload,
  }) {
    return RoomEvent(
      type: type ?? this.type,
      payload: payload ?? this.payload,
    );
  }
}
