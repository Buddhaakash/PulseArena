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
import 'package:pulsearena_server/src/generated/protocol.dart' as _il7vn57s;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_serialization/serverpod_serialization.dart' as _iss;
import '../arena/player_info.dart' as _ifkafgu9;
import '../arena/quiz_question_view.dart' as _ibc1b3hc;

@_is.immutable
abstract class RoomState
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const RoomState._({
    required this.code,
    required this.status,
    this.currentQuestionIndex,
    this.pulsePrompt,
    required this.players,
    this.currentQuestion,
    required this.questionActive,
    this.revealedCorrectIndex,
    required this.pulseCounts,
  });

  const factory RoomState({
    required String code,
    required String status,
    int? currentQuestionIndex,
    String? pulsePrompt,
    required List<_ifkafgu9.PlayerInfo> players,
    _ibc1b3hc.QuizQuestionView? currentQuestion,
    required bool questionActive,
    int? revealedCorrectIndex,
    required Map<String, int> pulseCounts,
  }) = _RoomStateImpl;

  factory RoomState.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomState(
      code: jsonSerialization['code'] as String,
      status: jsonSerialization['status'] as String,
      currentQuestionIndex: jsonSerialization['currentQuestionIndex'] as int?,
      pulsePrompt: jsonSerialization['pulsePrompt'] as String?,
      players: _il7vn57s.Protocol().deserialize<List<_ifkafgu9.PlayerInfo>>(
        jsonSerialization['players'],
      ),
      currentQuestion: jsonSerialization['currentQuestion'] == null
          ? null
          : _il7vn57s.Protocol().deserialize<_ibc1b3hc.QuizQuestionView>(
              jsonSerialization['currentQuestion'],
            ),
      questionActive: _is.BoolJsonExtension.fromJson(
        jsonSerialization['questionActive'],
      ),
      revealedCorrectIndex: jsonSerialization['revealedCorrectIndex'] as int?,
      pulseCounts: _il7vn57s.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['pulseCounts'],
      ),
    );
  }

  final String code;

  final String status;

  final int? currentQuestionIndex;

  final String? pulsePrompt;

  final List<_ifkafgu9.PlayerInfo> players;

  final _ibc1b3hc.QuizQuestionView? currentQuestion;

  final bool questionActive;

  final int? revealedCorrectIndex;

  final Map<String, int> pulseCounts;

  /// Returns a shallow copy of this [RoomState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomState copyWith({
    String? code,
    String? status,
    int? currentQuestionIndex,
    String? pulsePrompt,
    List<_ifkafgu9.PlayerInfo>? players,
    _ibc1b3hc.QuizQuestionView? currentQuestion =
        const _UndefinedRoomState$currentQuestion(),
    bool? questionActive,
    int? revealedCorrectIndex,
    Map<String, int>? pulseCounts,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is RoomState &&
            (identical(
                  other.code,
                  code,
                ) ||
                other.code == code) &&
            (identical(
                  other.status,
                  status,
                ) ||
                other.status == status) &&
            (identical(
                  other.currentQuestionIndex,
                  currentQuestionIndex,
                ) ||
                other.currentQuestionIndex == currentQuestionIndex) &&
            (identical(
                  other.pulsePrompt,
                  pulsePrompt,
                ) ||
                other.pulsePrompt == pulsePrompt) &&
            const _iss.DeepCollectionEquality().equals(
              other.players,
              players,
            ) &&
            (identical(
                  other.currentQuestion,
                  currentQuestion,
                ) ||
                other.currentQuestion == currentQuestion) &&
            (identical(
                  other.questionActive,
                  questionActive,
                ) ||
                other.questionActive == questionActive) &&
            (identical(
                  other.revealedCorrectIndex,
                  revealedCorrectIndex,
                ) ||
                other.revealedCorrectIndex == revealedCorrectIndex) &&
            const _iss.DeepCollectionEquality().equals(
              other.pulseCounts,
              pulseCounts,
            );
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      code,
      status,
      currentQuestionIndex,
      pulsePrompt,
      const _iss.DeepCollectionEquality().hash(players),
      currentQuestion,
      questionActive,
      revealedCorrectIndex,
      const _iss.DeepCollectionEquality().hash(pulseCounts),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomState',
      'code': code,
      'status': status,
      if (currentQuestionIndex != null)
        'currentQuestionIndex': currentQuestionIndex,
      if (pulsePrompt != null) 'pulsePrompt': pulsePrompt,
      'players': players.toJson(valueToJson: (v) => v.toJson()),
      if (currentQuestion != null) 'currentQuestion': currentQuestion?.toJson(),
      'questionActive': questionActive,
      if (revealedCorrectIndex != null)
        'revealedCorrectIndex': revealedCorrectIndex,
      'pulseCounts': pulseCounts.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomState',
      'code': code,
      'status': status,
      if (currentQuestionIndex != null)
        'currentQuestionIndex': currentQuestionIndex,
      if (pulsePrompt != null) 'pulsePrompt': pulsePrompt,
      'players': players.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (currentQuestion != null)
        'currentQuestion': currentQuestion?.toJsonForProtocol(),
      'questionActive': questionActive,
      if (revealedCorrectIndex != null)
        'revealedCorrectIndex': revealedCorrectIndex,
      'pulseCounts': pulseCounts.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRoomState$currentQuestion extends _is.UndefinedSentinel
    implements _ibc1b3hc.QuizQuestionView {
  const _UndefinedRoomState$currentQuestion();
}

class _RoomStateImpl extends RoomState {
  const _RoomStateImpl({
    required String code,
    required String status,
    int? currentQuestionIndex,
    String? pulsePrompt,
    required List<_ifkafgu9.PlayerInfo> players,
    _ibc1b3hc.QuizQuestionView? currentQuestion,
    required bool questionActive,
    int? revealedCorrectIndex,
    required Map<String, int> pulseCounts,
  }) : super._(
         code: code,
         status: status,
         currentQuestionIndex: currentQuestionIndex,
         pulsePrompt: pulsePrompt,
         players: players,
         currentQuestion: currentQuestion,
         questionActive: questionActive,
         revealedCorrectIndex: revealedCorrectIndex,
         pulseCounts: pulseCounts,
       );

  /// Returns a shallow copy of this [RoomState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomState copyWith({
    String? code,
    String? status,
    Object? currentQuestionIndex = _Undefined,
    Object? pulsePrompt = _Undefined,
    List<_ifkafgu9.PlayerInfo>? players,
    _ibc1b3hc.QuizQuestionView? currentQuestion =
        const _UndefinedRoomState$currentQuestion(),
    bool? questionActive,
    Object? revealedCorrectIndex = _Undefined,
    Map<String, int>? pulseCounts,
  }) {
    return RoomState(
      code: code ?? this.code,
      status: status ?? this.status,
      currentQuestionIndex: currentQuestionIndex is int?
          ? currentQuestionIndex
          : this.currentQuestionIndex,
      pulsePrompt: pulsePrompt is String? ? pulsePrompt : this.pulsePrompt,
      players: players ?? this.players.map((e0) => e0.copyWith()).toList(),
      currentQuestion: currentQuestion is _is.UndefinedSentinel
          ? this.currentQuestion?.copyWith()
          : currentQuestion,
      questionActive: questionActive ?? this.questionActive,
      revealedCorrectIndex: revealedCorrectIndex is int?
          ? revealedCorrectIndex
          : this.revealedCorrectIndex,
      pulseCounts:
          pulseCounts ??
          this.pulseCounts.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
    );
  }
}
