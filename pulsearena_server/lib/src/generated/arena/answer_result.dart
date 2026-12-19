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
import 'package:serverpod/serverpod.dart' as _is;

@_is.immutable
abstract class AnswerResult
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const AnswerResult._({
    required this.isCorrect,
    required this.points,
    required this.totalScore,
  });

  const factory AnswerResult({
    required bool isCorrect,
    required int points,
    required int totalScore,
  }) = _AnswerResultImpl;

  factory AnswerResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnswerResult(
      isCorrect: _is.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      points: jsonSerialization['points'] as int,
      totalScore: jsonSerialization['totalScore'] as int,
    );
  }

  final bool isCorrect;

  final int points;

  final int totalScore;

  /// Returns a shallow copy of this [AnswerResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AnswerResult copyWith({
    bool? isCorrect,
    int? points,
    int? totalScore,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is AnswerResult &&
            (identical(
                  other.isCorrect,
                  isCorrect,
                ) ||
                other.isCorrect == isCorrect) &&
            (identical(
                  other.points,
                  points,
                ) ||
                other.points == points) &&
            (identical(
                  other.totalScore,
                  totalScore,
                ) ||
                other.totalScore == totalScore);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      isCorrect,
      points,
      totalScore,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnswerResult',
      'isCorrect': isCorrect,
      'points': points,
      'totalScore': totalScore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnswerResult',
      'isCorrect': isCorrect,
      'points': points,
      'totalScore': totalScore,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _AnswerResultImpl extends AnswerResult {
  const _AnswerResultImpl({
    required bool isCorrect,
    required int points,
    required int totalScore,
  }) : super._(
         isCorrect: isCorrect,
         points: points,
         totalScore: totalScore,
       );

  /// Returns a shallow copy of this [AnswerResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AnswerResult copyWith({
    bool? isCorrect,
    int? points,
    int? totalScore,
  }) {
    return AnswerResult(
      isCorrect: isCorrect ?? this.isCorrect,
      points: points ?? this.points,
      totalScore: totalScore ?? this.totalScore,
    );
  }
}
