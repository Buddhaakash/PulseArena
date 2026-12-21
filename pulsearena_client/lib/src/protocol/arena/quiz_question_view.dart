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
abstract class QuizQuestionView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const QuizQuestionView._({
    required this.questionIndex,
    required this.prompt,
    required this.options,
    required this.durationSeconds,
  });

  const factory QuizQuestionView({
    required int questionIndex,
    required String prompt,
    required List<String> options,
    required int durationSeconds,
  }) = _QuizQuestionViewImpl;

  factory QuizQuestionView.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuizQuestionView(
      questionIndex: jsonSerialization['questionIndex'] as int,
      prompt: jsonSerialization['prompt'] as String,
      options: _iqactbc9.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      durationSeconds: jsonSerialization['durationSeconds'] as int,
    );
  }

  final int questionIndex;

  final String prompt;

  final List<String> options;

  final int durationSeconds;

  /// Returns a shallow copy of this [QuizQuestionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuizQuestionView copyWith({
    int? questionIndex,
    String? prompt,
    List<String>? options,
    int? durationSeconds,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is QuizQuestionView &&
            (identical(
                  other.questionIndex,
                  questionIndex,
                ) ||
                other.questionIndex == questionIndex) &&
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
                  other.durationSeconds,
                  durationSeconds,
                ) ||
                other.durationSeconds == durationSeconds);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      questionIndex,
      prompt,
      const _iss.DeepCollectionEquality().hash(options),
      durationSeconds,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuizQuestionView',
      'questionIndex': questionIndex,
      'prompt': prompt,
      'options': options.toJson(),
      'durationSeconds': durationSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuizQuestionView',
      'questionIndex': questionIndex,
      'prompt': prompt,
      'options': options.toJson(),
      'durationSeconds': durationSeconds,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuizQuestionViewImpl extends QuizQuestionView {
  const _QuizQuestionViewImpl({
    required int questionIndex,
    required String prompt,
    required List<String> options,
    required int durationSeconds,
  }) : super._(
         questionIndex: questionIndex,
         prompt: prompt,
         options: options,
         durationSeconds: durationSeconds,
       );

  /// Returns a shallow copy of this [QuizQuestionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuizQuestionView copyWith({
    int? questionIndex,
    String? prompt,
    List<String>? options,
    int? durationSeconds,
  }) {
    return QuizQuestionView(
      questionIndex: questionIndex ?? this.questionIndex,
      prompt: prompt ?? this.prompt,
      options: options ?? this.options.map((e0) => e0).toList(),
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }
}
