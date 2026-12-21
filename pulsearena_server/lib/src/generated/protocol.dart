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
import 'package:pulsearena_server/src/generated/arena/player_info.dart'
    as _ii1ifeuf;
import 'package:pulsearena_server/src/generated/arena/question_input.dart'
    as _iopx88qg;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'arena/answer.dart' as _ikyu6kly;
import 'arena/answer_result.dart' as _i7p3v6w4;
import 'arena/arena_exception.dart' as _idyo69hu;
import 'arena/player.dart' as _ijxy6dfp;
import 'arena/player_credentials.dart' as _ix2w6rww;
import 'arena/player_info.dart' as _ilrrskqw;
import 'arena/pulse_vote.dart' as _ic4b2zfn;
import 'arena/question_input.dart' as _io9fle17;
import 'arena/quiz_question.dart' as _iaa17nrq;
import 'arena/quiz_question_view.dart' as _ixtidrrk;
import 'arena/room.dart' as _insoufqz;
import 'arena/room_credentials.dart' as _iahtfh1u;
import 'arena/room_event.dart' as _iq607gto;
import 'arena/room_state.dart' as _ijl4zg24;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'arena/answer.dart';
export 'arena/answer_result.dart';
export 'arena/arena_exception.dart';
export 'arena/player.dart';
export 'arena/player_credentials.dart';
export 'arena/player_info.dart';
export 'arena/pulse_vote.dart';
export 'arena/question_input.dart';
export 'arena/quiz_question.dart';
export 'arena/quiz_question_view.dart';
export 'arena/room.dart';
export 'arena/room_credentials.dart';
export 'arena/room_event.dart';
export 'arena/room_state.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ikyu6kly.Answer>,
          _is.getType<_i7p3v6w4.AnswerResult>,
          _is.getType<_idyo69hu.ArenaException>,
          _is.getType<_ijxy6dfp.Player>,
          _is.getType<_ix2w6rww.PlayerCredentials>,
          _is.getType<_ilrrskqw.PlayerInfo>,
          _is.getType<_ic4b2zfn.PulseVote>,
          _is.getType<_io9fle17.QuestionInput>,
          _is.getType<_iaa17nrq.QuizQuestion>,
          _is.getType<_ixtidrrk.QuizQuestionView>,
          _is.getType<_insoufqz.Room>,
          _is.getType<_iahtfh1u.RoomCredentials>,
          _is.getType<_iq607gto.RoomEvent>,
          _is.getType<_ijl4zg24.RoomState>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ikyu6kly.Answer?>,
          _is.getType<_i7p3v6w4.AnswerResult?>,
          _is.getType<_idyo69hu.ArenaException?>,
          _is.getType<_ijxy6dfp.Player?>,
          _is.getType<_ix2w6rww.PlayerCredentials?>,
          _is.getType<_ilrrskqw.PlayerInfo?>,
          _is.getType<_ic4b2zfn.PulseVote?>,
          _is.getType<_io9fle17.QuestionInput?>,
          _is.getType<_iaa17nrq.QuizQuestion?>,
          _is.getType<_ixtidrrk.QuizQuestionView?>,
          _is.getType<_insoufqz.Room?>,
          _is.getType<_iahtfh1u.RoomCredentials?>,
          _is.getType<_iq607gto.RoomEvent?>,
          _is.getType<_ijl4zg24.RoomState?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<String>>,
          _is.getType<List<_ilrrskqw.PlayerInfo>>,
          _is.getType<Map<String, int>>,
          _is.getType<List<_iopx88qg.QuestionInput>>,
          _is.getType<List<_ii1ifeuf.PlayerInfo>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'Answer',
          'AnswerResult',
          'ArenaException',
          'Player',
          'PlayerCredentials',
          'PlayerInfo',
          'PulseVote',
          'QuestionInput',
          'QuizQuestion',
          'QuizQuestionView',
          'Room',
          'RoomCredentials',
          'RoomEvent',
          'RoomState',
          'Greeting',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'answer',
      dartName: 'Answer',
      schema: 'public',
      module: 'pulsearena',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'playerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'questionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'choice',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isCorrect',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'answeredAtMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'answer__roomId__playerId__questionIndex__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'playerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionIndex',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'player',
      dartName: 'Player',
      schema: 'public',
      module: 'pulsearena',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'sessionToken',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'player__sessionToken__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionToken',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'pulse_vote',
      dartName: 'PulseVote',
      schema: 'public',
      module: 'pulsearena',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'playerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'emoji',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'pulse_vote__roomId__playerId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'playerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'quiz_question',
      dartName: 'QuizQuestion',
      schema: 'public',
      module: 'pulsearena',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'questionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'prompt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'options',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'correctIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'durationSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'quiz_question__roomId__questionIndex__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionIndex',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room',
      dartName: 'Room',
      schema: 'public',
      module: 'pulsearena',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostToken',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currentQuestionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'questionStartedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'pulsePrompt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ikyu6kly.Answer) {
      return _ikyu6kly.Answer.fromJson(data) as T;
    }
    if (t == _i7p3v6w4.AnswerResult) {
      return _i7p3v6w4.AnswerResult.fromJson(data) as T;
    }
    if (t == _idyo69hu.ArenaException) {
      return _idyo69hu.ArenaException.fromJson(data) as T;
    }
    if (t == _ijxy6dfp.Player) {
      return _ijxy6dfp.Player.fromJson(data) as T;
    }
    if (t == _ix2w6rww.PlayerCredentials) {
      return _ix2w6rww.PlayerCredentials.fromJson(data) as T;
    }
    if (t == _ilrrskqw.PlayerInfo) {
      return _ilrrskqw.PlayerInfo.fromJson(data) as T;
    }
    if (t == _ic4b2zfn.PulseVote) {
      return _ic4b2zfn.PulseVote.fromJson(data) as T;
    }
    if (t == _io9fle17.QuestionInput) {
      return _io9fle17.QuestionInput.fromJson(data) as T;
    }
    if (t == _iaa17nrq.QuizQuestion) {
      return _iaa17nrq.QuizQuestion.fromJson(data) as T;
    }
    if (t == _ixtidrrk.QuizQuestionView) {
      return _ixtidrrk.QuizQuestionView.fromJson(data) as T;
    }
    if (t == _insoufqz.Room) {
      return _insoufqz.Room.fromJson(data) as T;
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
    if (t == _is.getType<_ikyu6kly.Answer?>()) {
      return (data != null ? _ikyu6kly.Answer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7p3v6w4.AnswerResult?>()) {
      return (data != null ? _i7p3v6w4.AnswerResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idyo69hu.ArenaException?>()) {
      return (data != null ? _idyo69hu.ArenaException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijxy6dfp.Player?>()) {
      return (data != null ? _ijxy6dfp.Player.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix2w6rww.PlayerCredentials?>()) {
      return (data != null ? _ix2w6rww.PlayerCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilrrskqw.PlayerInfo?>()) {
      return (data != null ? _ilrrskqw.PlayerInfo.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ic4b2zfn.PulseVote?>()) {
      return (data != null ? _ic4b2zfn.PulseVote.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_io9fle17.QuestionInput?>()) {
      return (data != null ? _io9fle17.QuestionInput.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iaa17nrq.QuizQuestion?>()) {
      return (data != null ? _iaa17nrq.QuizQuestion.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixtidrrk.QuizQuestionView?>()) {
      return (data != null ? _ixtidrrk.QuizQuestionView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_insoufqz.Room?>()) {
      return (data != null ? _insoufqz.Room.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iahtfh1u.RoomCredentials?>()) {
      return (data != null ? _iahtfh1u.RoomCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq607gto.RoomEvent?>()) {
      return (data != null ? _iq607gto.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijl4zg24.RoomState?>()) {
      return (data != null ? _ijl4zg24.RoomState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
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
    if (t == List<_iopx88qg.QuestionInput>) {
      return (data as List)
              .map((e) => deserialize<_iopx88qg.QuestionInput>(e))
              .toList()
          as T;
    }
    if (t == List<_ii1ifeuf.PlayerInfo>) {
      return (data as List)
              .map((e) => deserialize<_ii1ifeuf.PlayerInfo>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ikyu6kly.Answer => 'Answer',
      _i7p3v6w4.AnswerResult => 'AnswerResult',
      _idyo69hu.ArenaException => 'ArenaException',
      _ijxy6dfp.Player => 'Player',
      _ix2w6rww.PlayerCredentials => 'PlayerCredentials',
      _ilrrskqw.PlayerInfo => 'PlayerInfo',
      _ic4b2zfn.PulseVote => 'PulseVote',
      _io9fle17.QuestionInput => 'QuestionInput',
      _iaa17nrq.QuizQuestion => 'QuizQuestion',
      _ixtidrrk.QuizQuestionView => 'QuizQuestionView',
      _insoufqz.Room => 'Room',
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
      case _ikyu6kly.Answer():
        return 'Answer';
      case _i7p3v6w4.AnswerResult():
        return 'AnswerResult';
      case _idyo69hu.ArenaException():
        return 'ArenaException';
      case _ijxy6dfp.Player():
        return 'Player';
      case _ix2w6rww.PlayerCredentials():
        return 'PlayerCredentials';
      case _ilrrskqw.PlayerInfo():
        return 'PlayerInfo';
      case _ic4b2zfn.PulseVote():
        return 'PulseVote';
      case _io9fle17.QuestionInput():
        return 'QuestionInput';
      case _iaa17nrq.QuizQuestion():
        return 'QuizQuestion';
      case _ixtidrrk.QuizQuestionView():
        return 'QuizQuestionView';
      case _insoufqz.Room():
        return 'Room';
      case _iahtfh1u.RoomCredentials():
        return 'RoomCredentials';
      case _iq607gto.RoomEvent():
        return 'RoomEvent';
      case _ijl4zg24.RoomState():
        return 'RoomState';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Answer') {
      return deserialize<_ikyu6kly.Answer>(data['data']);
    }
    if (dataClassName == 'AnswerResult') {
      return deserialize<_i7p3v6w4.AnswerResult>(data['data']);
    }
    if (dataClassName == 'ArenaException') {
      return deserialize<_idyo69hu.ArenaException>(data['data']);
    }
    if (dataClassName == 'Player') {
      return deserialize<_ijxy6dfp.Player>(data['data']);
    }
    if (dataClassName == 'PlayerCredentials') {
      return deserialize<_ix2w6rww.PlayerCredentials>(data['data']);
    }
    if (dataClassName == 'PlayerInfo') {
      return deserialize<_ilrrskqw.PlayerInfo>(data['data']);
    }
    if (dataClassName == 'PulseVote') {
      return deserialize<_ic4b2zfn.PulseVote>(data['data']);
    }
    if (dataClassName == 'QuestionInput') {
      return deserialize<_io9fle17.QuestionInput>(data['data']);
    }
    if (dataClassName == 'QuizQuestion') {
      return deserialize<_iaa17nrq.QuizQuestion>(data['data']);
    }
    if (dataClassName == 'QuizQuestionView') {
      return deserialize<_ixtidrrk.QuizQuestionView>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_insoufqz.Room>(data['data']);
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ikyu6kly.Answer:
        return _ikyu6kly.Answer.t;
      case _ijxy6dfp.Player:
        return _ijxy6dfp.Player.t;
      case _ic4b2zfn.PulseVote:
        return _ic4b2zfn.PulseVote.t;
      case _iaa17nrq.QuizQuestion:
        return _iaa17nrq.QuizQuestion.t;
      case _insoufqz.Room:
        return _insoufqz.Room.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
