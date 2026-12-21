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
abstract class RoomCredentials
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const RoomCredentials._({
    required this.code,
    required this.hostToken,
  });

  const factory RoomCredentials({
    required String code,
    required String hostToken,
  }) = _RoomCredentialsImpl;

  factory RoomCredentials.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomCredentials(
      code: jsonSerialization['code'] as String,
      hostToken: jsonSerialization['hostToken'] as String,
    );
  }

  final String code;

  final String hostToken;

  /// Returns a shallow copy of this [RoomCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomCredentials copyWith({
    String? code,
    String? hostToken,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is RoomCredentials &&
            (identical(
                  other.code,
                  code,
                ) ||
                other.code == code) &&
            (identical(
                  other.hostToken,
                  hostToken,
                ) ||
                other.hostToken == hostToken);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      code,
      hostToken,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomCredentials',
      'code': code,
      'hostToken': hostToken,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomCredentials',
      'code': code,
      'hostToken': hostToken,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomCredentialsImpl extends RoomCredentials {
  const _RoomCredentialsImpl({
    required String code,
    required String hostToken,
  }) : super._(
         code: code,
         hostToken: hostToken,
       );

  /// Returns a shallow copy of this [RoomCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomCredentials copyWith({
    String? code,
    String? hostToken,
  }) {
    return RoomCredentials(
      code: code ?? this.code,
      hostToken: hostToken ?? this.hostToken,
    );
  }
}
