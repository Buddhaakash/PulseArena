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
import 'package:pulsearena_client/src/protocol/protocol.dart' as _iqactbc9;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_serialization/serverpod_serialization.dart' as _iss;

@_isc.immutable
abstract class QuestionInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const QuestionInput._({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.durationSeconds,
  });

  const factory QuestionInput({
    required String prompt,
    required List<String> options,
    required int correctIndex,
    required int durationSeconds,
  }) = _QuestionInputImpl;

  factory QuestionInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionInput(
      prompt: jsonSerialization['prompt'] as String,
      options: _iqactbc9.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      correctIndex: jsonSerialization['correctIndex'] as int,
      durationSeconds: jsonSerialization['durationSeconds'] as int,
    );
  }

  final String prompt;

  final List<String> options;

  final int correctIndex;

  final int durationSeconds;

  /// Returns a shallow copy of this [QuestionInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestionInput copyWith({
    String? prompt,
    List<String>? options,
    int? correctIndex,
    int? durationSeconds,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is QuestionInput &&
            (identical(
                  other.prompt,
                  prompt,
                ) ||
                other.prompt == prompt) &&
            const _iss.DeepCollectionEquality().equals(
              other.options,
              options,
            ) &&
            (identical(
                  other.correctIndex,
                  correctIndex,
                ) ||
                other.correctIndex == correctIndex) &&
            (identical(
                  other.durationSeconds,
                  durationSeconds,
                ) ||
                other.durationSeconds == durationSeconds);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      prompt,
      const _iss.DeepCollectionEquality().hash(options),
      correctIndex,
      durationSeconds,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionInput',
      'prompt': prompt,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      'durationSeconds': durationSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionInput',
      'prompt': prompt,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      'durationSeconds': durationSeconds,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuestionInputImpl extends QuestionInput {
  const _QuestionInputImpl({
    required String prompt,
    required List<String> options,
    required int correctIndex,
    required int durationSeconds,
  }) : super._(
         prompt: prompt,
         options: options,
         correctIndex: correctIndex,
         durationSeconds: durationSeconds,
       );

  /// Returns a shallow copy of this [QuestionInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestionInput copyWith({
    String? prompt,
    List<String>? options,
    int? correctIndex,
    int? durationSeconds,
  }) {
    return QuestionInput(
      prompt: prompt ?? this.prompt,
      options: options ?? this.options.map((e0) => e0).toList(),
      correctIndex: correctIndex ?? this.correctIndex,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }
}
