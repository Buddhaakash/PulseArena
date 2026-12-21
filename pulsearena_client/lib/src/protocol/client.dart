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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:pulsearena_client/src/protocol/arena/answer_result.dart'
    as _iixo007t;
import 'package:pulsearena_client/src/protocol/arena/player_credentials.dart'
    as _i7w63aih;
import 'package:pulsearena_client/src/protocol/arena/player_info.dart'
    as _ijtropfd;
import 'package:pulsearena_client/src/protocol/arena/question_input.dart'
    as _i56quwxd;
import 'package:pulsearena_client/src/protocol/arena/quiz_question_view.dart'
    as _ig8c3lom;
import 'package:pulsearena_client/src/protocol/arena/room_credentials.dart'
    as _ig1ss9wk;
import 'package:pulsearena_client/src/protocol/arena/room_event.dart'
    as _iqe4i7tl;
import 'package:pulsearena_client/src/protocol/arena/room_state.dart'
    as _iodgzo2s;
import 'package:pulsearena_client/src/protocol/greetings/greeting.dart'
    as _in8dwxzk;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Room, quiz, scoring, and live pulse operations for PulseArena.
/// {@category Endpoint}
class EndpointRoom extends _isc.EndpointRef {
  EndpointRoom(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  /// Creates a room and returns the private host token needed for controls.
  _ida.Future<_ig1ss9wk.RoomCredentials> createRoom() =>
      caller.callServerEndpoint<_ig1ss9wk.RoomCredentials>(
        'room',
        'createRoom',
        {},
      );

  /// Adds a player to an open room and returns the private player token.
  _ida.Future<_i7w63aih.PlayerCredentials> joinRoom(
    String code,
    String name,
  ) => caller.callServerEndpoint<_i7w63aih.PlayerCredentials>(
    'room',
    'joinRoom',
    {
      'code': code,
      'name': name,
    },
  );

  /// Replaces the quiz questions while the room is still in the lobby.
  _ida.Future<void> addQuestions(
    String code,
    String hostToken,
    List<_i56quwxd.QuestionInput> questions,
  ) => caller.callServerEndpoint<void>(
    'room',
    'addQuestions',
    {
      'code': code,
      'hostToken': hostToken,
      'questions': questions,
    },
  );

  /// Starts quiz mode for a room with at least one question.
  _ida.Future<void> startQuiz(
    String code,
    String hostToken,
  ) => caller.callServerEndpoint<void>(
    'room',
    'startQuiz',
    {
      'code': code,
      'hostToken': hostToken,
    },
  );

  /// Starts a question and broadcasts only its public fields.
  _ida.Future<_ig8c3lom.QuizQuestionView> startQuestion(
    String code,
    String hostToken,
    int questionIndex,
  ) => caller.callServerEndpoint<_ig8c3lom.QuizQuestionView>(
    'room',
    'startQuestion',
    {
      'code': code,
      'hostToken': hostToken,
      'questionIndex': questionIndex,
    },
  );

  /// Records one answer per player and question; scoring uses server time.
  _ida.Future<_iixo007t.AnswerResult> submitAnswer(
    String code,
    String playerToken,
    int choice,
  ) => caller.callServerEndpoint<_iixo007t.AnswerResult>(
    'room',
    'submitAnswer',
    {
      'code': code,
      'playerToken': playerToken,
      'choice': choice,
    },
  );

  /// Ends the current question and reveals its correct option to the room.
  _ida.Future<void> endQuestion(
    String code,
    String hostToken,
  ) => caller.callServerEndpoint<void>(
    'room',
    'endQuestion',
    {
      'code': code,
      'hostToken': hostToken,
    },
  );

  /// Returns players ordered by score, with ties resolved by earlier player id.
  _ida.Future<List<_ijtropfd.PlayerInfo>> getLeaderboard(String code) =>
      caller.callServerEndpoint<List<_ijtropfd.PlayerInfo>>(
        'room',
        'getLeaderboard',
        {'code': code},
      );

  /// Switches a room to pulse mode and resets its previous reactions.
  _ida.Future<void> startPulse(
    String code,
    String hostToken,
    String prompt,
  ) => caller.callServerEndpoint<void>(
    'room',
    'startPulse',
    {
      'code': code,
      'hostToken': hostToken,
      'prompt': prompt,
    },
  );

  /// Stores each player's current reaction and broadcasts the aggregate.
  _ida.Future<void> sendPulse(
    String code,
    String playerToken,
    String emoji,
  ) => caller.callServerEndpoint<void>(
    'room',
    'sendPulse',
    {
      'code': code,
      'playerToken': playerToken,
      'emoji': emoji,
    },
  );

  /// Finishes the room and broadcasts its final leaderboard.
  _ida.Future<void> endRoom(
    String code,
    String hostToken,
  ) => caller.callServerEndpoint<void>(
    'room',
    'endRoom',
    {
      'code': code,
      'hostToken': hostToken,
    },
  );

  /// Returns a snapshot so new and reconnected clients can catch up.
  _ida.Future<_iodgzo2s.RoomState> getRoomState(String code) =>
      caller.callServerEndpoint<_iodgzo2s.RoomState>(
        'room',
        'getRoomState',
        {'code': code},
      );

  /// Streams room events; clients should fetch [getRoomState] after connecting.
  _ida.Stream<_iqe4i7tl.RoomEvent> watchRoom(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iqe4i7tl.RoomEvent>,
        _iqe4i7tl.RoomEvent
      >(
        'room',
        'watchRoom',
        {'code': code},
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_in8dwxzk.Greeting> hello(String name) =>
      caller.callServerEndpoint<_in8dwxzk.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointRoom room = EndpointRoom(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'room': room,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
