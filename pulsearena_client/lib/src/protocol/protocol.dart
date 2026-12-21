/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:pulsearena_client/src/protocol/arena/player_info.dart'
    as _ijtropfd;
import 'package:pulsearena_client/src/protocol/arena/question_input.dart'
    as _i56quwxd;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'arena/answer_result.dart' as _i7p3v6w4;
import 'arena/arena_exception.dart' as _idyo69hu;
import 'arena/player_credentials.dart' as _ix2w6rww;
import 'arena/player_info.dart' as _ilrrskqw;
import 'arena/question_input.dart' as _io9fle17;
import 'arena/quiz_question_view.dart' as _ixtidrrk;
import 'arena/room_credentials.dart' as _iahtfh1u;
import 'arena/room_event.dart' as _iq607gto;
import 'arena/room_state.dart' as _ijl4zg24;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'arena/answer_result.dart';
export 'arena/arena_exception.dart';
export 'arena/player_credentials.dart';
export 'arena/player_info.dart';
export 'arena/question_input.dart';
export 'arena/quiz_question_view.dart';
export 'arena/room_credentials.dart';
export 'arena/room_event.dart';
export 'arena/room_state.dart';
export 'greetings/greeting.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i7p3v6w4.AnswerResult>,
          _isc.getType<_idyo69hu.ArenaException>,
          _isc.getType<_ix2w6rww.PlayerCredentials>,
          _isc.getType<_ilrrskqw.PlayerInfo>,
          _isc.getType<_io9fle17.QuestionInput>,
          _isc.getType<_ixtidrrk.QuizQuestionView>,
          _isc.getType<_iahtfh1u.RoomCredentials>,
          _isc.getType<_iq607gto.RoomEvent>,
          _isc.getType<_ijl4zg24.RoomState>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i7p3v6w4.AnswerResult?>,
          _isc.getType<_idyo69hu.ArenaException?>,
          _isc.getType<_ix2w6rww.PlayerCredentials?>,
          _isc.getType<_ilrrskqw.PlayerInfo?>,
          _isc.getType<_io9fle17.QuestionInput?>,
          _isc.getType<_ixtidrrk.QuizQuestionView?>,
          _isc.getType<_iahtfh1u.RoomCredentials?>,
          _isc.getType<_iq607gto.RoomEvent?>,
          _isc.getType<_ijl4zg24.RoomState?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ilrrskqw.PlayerInfo>>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_i56quwxd.QuestionInput>>,
          _isc.getType<List<_ijtropfd.PlayerInfo>>,
        ],
        modules: const [],
        classNames: const [
          'AnswerResult',
          'ArenaException',
          'PlayerCredentials',
          'PlayerInfo',
          'QuestionInput',
          'QuizQuestionView',
          'RoomCredentials',
          'RoomEvent',
          'RoomState',
          'Greeting',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i7p3v6w4.AnswerResult) {
      return _i7p3v6w4.AnswerResult.fromJson(data) as T;
    }
    if (t == _idyo69hu.ArenaException) {
      return _idyo69hu.ArenaException.fromJson(data) as T;
    }
    if (t == _ix2w6rww.PlayerCredentials) {
      return _ix2w6rww.PlayerCredentials.fromJson(data) as T;
    }
    if (t == _ilrrskqw.PlayerInfo) {
      return _ilrrskqw.PlayerInfo.fromJson(data) as T;
    }
    if (t == _io9fle17.QuestionInput) {
      return _io9fle17.QuestionInput.fromJson(data) as T;
    }
    if (t == _ixtidrrk.QuizQuestionView) {
      return _ixtidrrk.QuizQuestionView.fromJson(data) as T;
    }
    if (t == _iahtfh1u.RoomCredentials) {
      return _iahtfh1u.RoomCredentials.fromJson(data) as T;
    }
    if (t == _iq607gto.RoomEvent) {
      return _iq607gto.RoomEvent.fromJson(data) as T;
    }
    if (t == _ijl4zg24.RoomState) {
      return _ijl4zg24.RoomState.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_i7p3v6w4.AnswerResult?>()) {
      return (data != null ? _i7p3v6w4.AnswerResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idyo69hu.ArenaException?>()) {
      return (data != null ? _idyo69hu.ArenaException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix2w6rww.PlayerCredentials?>()) {
      return (data != null ? _ix2w6rww.PlayerCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilrrskqw.PlayerInfo?>()) {
      return (data != null ? _ilrrskqw.PlayerInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_io9fle17.QuestionInput?>()) {
      return (data != null ? _io9fle17.QuestionInput.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixtidrrk.QuizQuestionView?>()) {
      return (data != null ? _ixtidrrk.QuizQuestionView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iahtfh1u.RoomCredentials?>()) {
      return (data != null ? _iahtfh1u.RoomCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq607gto.RoomEvent?>()) {
      return (data != null ? _iq607gto.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijl4zg24.RoomState?>()) {
      return (data != null ? _ijl4zg24.RoomState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ilrrskqw.PlayerInfo>) {
      return (data as List)
              .map((e) => deserialize<_ilrrskqw.PlayerInfo>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_i56quwxd.QuestionInput>) {
      return (data as List)
              .map((e) => deserialize<_i56quwxd.QuestionInput>(e))
              .toList()
          as T;
    }
    if (t == List<_ijtropfd.PlayerInfo>) {
      return (data as List)
              .map((e) => deserialize<_ijtropfd.PlayerInfo>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i7p3v6w4.AnswerResult => 'AnswerResult',
      _idyo69hu.ArenaException => 'ArenaException',
      _ix2w6rww.PlayerCredentials => 'PlayerCredentials',
      _ilrrskqw.PlayerInfo => 'PlayerInfo',
      _io9fle17.QuestionInput => 'QuestionInput',
      _ixtidrrk.QuizQuestionView => 'QuizQuestionView',
      _iahtfh1u.RoomCredentials => 'RoomCredentials',
      _iq607gto.RoomEvent => 'RoomEvent',
      _ijl4zg24.RoomState => 'RoomState',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('pulsearena.', '');
    }

    switch (data) {
      case _i7p3v6w4.AnswerResult():
        return 'AnswerResult';
      case _idyo69hu.ArenaException():
        return 'ArenaException';
      case _ix2w6rww.PlayerCredentials():
        return 'PlayerCredentials';
      case _ilrrskqw.PlayerInfo():
        return 'PlayerInfo';
      case _io9fle17.QuestionInput():
        return 'QuestionInput';
      case _ixtidrrk.QuizQuestionView():
        return 'QuizQuestionView';
      case _iahtfh1u.RoomCredentials():
        return 'RoomCredentials';
      case _iq607gto.RoomEvent():
        return 'RoomEvent';
      case _ijl4zg24.RoomState():
        return 'RoomState';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AnswerResult') {
      return deserialize<_i7p3v6w4.AnswerResult>(data['data']);
    }
    if (dataClassName == 'ArenaException') {
      return deserialize<_idyo69hu.ArenaException>(data['data']);
    }
    if (dataClassName == 'PlayerCredentials') {
      return deserialize<_ix2w6rww.PlayerCredentials>(data['data']);
    }
    if (dataClassName == 'PlayerInfo') {
      return deserialize<_ilrrskqw.PlayerInfo>(data['data']);
    }
    if (dataClassName == 'QuestionInput') {
      return deserialize<_io9fle17.QuestionInput>(data['data']);
    }
    if (dataClassName == 'QuizQuestionView') {
      return deserialize<_ixtidrrk.QuizQuestionView>(data['data']);
    }
    if (dataClassName == 'RoomCredentials') {
      return deserialize<_iahtfh1u.RoomCredentials>(data['data']);
    }
    if (dataClassName == 'RoomEvent') {
      return deserialize<_iq607gto.RoomEvent>(data['data']);
    }
    if (dataClassName == 'RoomState') {
      return deserialize<_ijl4zg24.RoomState>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'pulsearena';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
