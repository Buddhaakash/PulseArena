import 'dart:math';

/// Local, single-device demonstration of the documented server contract.
class DemoBackend {
  final _random = Random();
  final _rooms = <String, _Room>{};
  Map<String, dynamic> _profile = {
    'name': 'Student',
    'college': '',
    'branch': '',
    'email': '',
    'year': 1,
    'quizzesPlayed': 0,
    'bestScore': 0, 
  };

  static const _subjects = [
    {
      'id': 'math',
      'name': 'Mathematics',
      'concepts': [
        {'id': 'algebra', 'name': 'Algebra'},
        {'id': 'geometry', 'name': 'Geometry'},
      ],
    },
    {
      'id': 'science',
      'name': 'Science',
      'concepts': [
        {'id': 'physics', 'name': 'Physics'},
        {'id': 'biology', 'name': 'Biology'},
      ],
    },
    {
      'id': 'cs',
      'name': 'Computer Science',
      'concepts': [
        {'id': 'logic', 'name': 'Logic'},
        {'id': 'structures', 'name': 'Data structures'},
      ],
    },
  ];

  static const _questions = <String, List<_Question>>{
    'algebra': [
      _Question(
        'Solve 2x + 4 = 10.',
        ['2', '3', '5', '7'],
        1,
        'Subtract 4, then divide by 2.',
      ),
      _Question(
        'What is the value of x² when x = 4?',
        ['8', '12', '16', '20'],
        2,
        '4 multiplied by 4 is 16.',
      ),
    ],
    'geometry': [
      _Question(
        'How many degrees are in a triangle?',
        ['90', '180', '270', '360'],
        1,
        'The interior angles sum to 180 degrees.',
      ),
    ],
    'physics': [
      _Question(
        'What is the SI unit of force?',
        ['Joule', 'Watt', 'Newton', 'Pascal'],
        2,
        'Force is measured in newtons.',
      ),
    ],
    'biology': [
      _Question(
        'Which organelle produces most cellular ATP?',
        ['Nucleus', 'Mitochondrion', 'Ribosome', 'Golgi apparatus'],
        1,
        'Mitochondria produce ATP through cellular respiration.',
      ),
    ],
    'logic': [
      _Question(
        'When is A AND B true?',
        [
          'Both are true',
          'Either is true',
          'Both are false',
          'Only A is false',
        ],
        0,
        'AND is true only when both inputs are true.',
      ),
    ],
    'structures': [
      _Question(
        'Which structure follows last in, first out?',
        ['Queue', 'Stack', 'Tree', 'Graph'],
        1,
        'A stack removes the most recently added item first.',
      ),
    ],
  };

  Map<String, dynamic> request(
    String method,
    String path,
    Map<String, dynamic> body,
  ) {
    final uri = Uri.parse(path);
    path = uri.path;
    if (method == 'GET' && path == '/greeting')
      return {'message': 'Welcome to PulseArena!'};
    if (path == '/student') {
      if (method == 'PUT') {
        for (final key in ['name', 'college', 'branch', 'email', 'year']) {
          if (body.containsKey(key)) _profile[key] = body[key];
        }
      }
      if (method == 'GET' || method == 'PUT') return Map.of(_profile);
    }
    if (method == 'GET' && path == '/subjects') return {'subjects': _subjects};
    if (method == 'POST' && path == '/rooms') {
      final topics = (body['topics'] as List).cast<String>();
      final questions = [for (final topic in topics) ...?_questions[topic]];
      if (questions.isEmpty) throw StateError('Select at least one topic');
      String id;
      do {
        id = (1000 + _random.nextInt(9000)).toString();
      } while (_rooms.containsKey(id));
      final room = _Room(id, questions, body['name'] as String);
      _rooms[id] = room;
      return {'roomId': id, 'playerId': 'host'};
    }
    final parts = path.split('/').where((p) => p.isNotEmpty).toList();
    if (parts.length < 2 || parts[0] != 'rooms')
      throw StateError('Endpoint not found');
    final room = _rooms[parts[1]];
    if (room == null) throw StateError('Room not found on this device');
    final action = parts.length > 2 ? parts[2] : '';
    if (method == 'GET' && action.isEmpty) return room.toJson();
    if (action == 'pulse') {
      final playerId = method == 'GET'
          ? uri.queryParameters['playerId']
          : body['playerId'] as String?;
      if (playerId == null || !room.players.containsKey(playerId)) {
        throw StateError('Player not found');
      }
      final operation = parts.length > 3 ? parts[3] : '';
      if (method == 'GET' && operation.isEmpty) {
        return {'poll': room.pulse?.toJson(playerId)};
      }
      if (method == 'POST' && operation.isEmpty) {
        if (playerId != 'host')
          throw StateError('Only the host can create a poll');
        if (room.pulse?.isOpen == true)
          throw StateError('Close the current poll first');
        final question = (body['question'] as String).trim();
        final options = (body['options'] as List)
            .cast<String>()
            .map((s) => s.trim())
            .toList();
        if (question.isEmpty ||
            options.length < 2 ||
            options.length > 6 ||
            options.any((s) => s.isEmpty) ||
            options.toSet().length != options.length) {
          throw StateError('Enter a question and 2–6 different options');
        }
        room.pulse = _Pulse(
          '${DateTime.now().microsecondsSinceEpoch}',
          question,
          options,
        );
        return {'ok': true};
      }
      final pulse = room.pulse;
      if (pulse == null || body['pollId'] != pulse.id)
        throw StateError('Poll not found');
      if (method == 'POST' && operation == 'vote') {
        final choice = body['choice'] as int;
        if (!pulse.isOpen || choice < 0 || choice >= pulse.options.length)
          throw StateError('Poll is closed or choice is invalid');
        if (pulse.votes.containsKey(playerId))
          throw StateError('You have already voted');
        pulse.votes[playerId] = choice;
        return {'ok': true};
      }
      if (method == 'POST' && operation == 'close') {
        if (playerId != 'host')
          throw StateError('Only the host can close a poll');
        pulse.isOpen = false;
        return {'ok': true};
      }
      throw StateError('Endpoint not found');
    }
    if (method == 'POST' && action == 'control') {
      if (body['playerId'] != 'host')
        throw StateError('Only the host can control the quiz');
      switch (body['action']) {
        case 'pause':
          if (!room.started || room.finished)
            throw StateError('No active quiz');
          room.paused = true;
          break;
        case 'resume':
          if (!room.paused) throw StateError('Quiz is not paused');
          room.paused = false;
          break;
        case 'end':
          if (!room.started) throw StateError('No active quiz');
          room.finished = true;
          room.paused = false;
          break;
        default:
          throw StateError('Unknown action');
      }
      return {'ok': true};
    }
    if (method == 'POST' && action == 'join') {
      if (room.started) throw StateError('The quiz has already started');
      if (room.players.length >= 50) throw StateError('Room is full');
      final id = 'player${room.players.length}';
      room.players[id] = {
        'id': id,
        'name': body['name'],
        'score': 0,
        'isBot': false,
      };
      return {'playerId': id};
    }
    if (method == 'POST' && action == 'start') {
      if (body['playerId'] != 'host')
        throw StateError('Only the host can start');
      room.started = true;
      room.paused = false;
      room.finished = false;
      room.answers.clear();
      for (final player in room.players.values) {
        player['score'] = 0;
      }
      _profile['quizzesPlayed'] = (_profile['quizzesPlayed'] as int) + 1;
      return {'phase': 'quiz'};
    }
    if (method == 'GET' && action == 'questions') {
      if (!room.started) throw StateError('The quiz has not started');
      return {
        'questions': [
          for (final q in room.questions)
            {'text': q.text, 'options': q.options},
        ],
      };
    }
    if (method == 'POST' && action == 'answers') {
      if (room.paused || room.finished)
        throw StateError('Quiz is paused or ended');
      final player = room.players[body['playerId']];
      final index = body['questionIndex'] as int;
      final choice = body['choice'] as int;
      if (!room.started ||
          player == null ||
          index < 0 ||
          index >= room.questions.length) {
        throw StateError('Invalid answer');
      }
      final q = room.questions[index];
      if (choice < -1 || choice >= q.options.length)
        throw StateError('Invalid choice');
      final key = '${body['playerId']}:$index';
      final result = room.answers.putIfAbsent(key, () {
        final correct = choice == q.correct;
        final points = correct ? 10 : 0;
        player['score'] = (player['score'] as int) + points;
        if (body['playerId'] == 'host' &&
            (player['score'] as int) > (_profile['bestScore'] as int)) {
          _profile['bestScore'] = player['score'];
        }
        return {
          'correct': correct,
          'correctIndex': q.correct,
          'points': points,
          'score': player['score'],
          'explanation': q.reason,
        };
      });
      if (room.answers.length >= room.questions.length * room.players.length)
        room.finished = true;
      return result;
    }
    throw StateError('Endpoint not found');
  }
}

class _Question {
  final String text;
  final List<String> options;
  final int correct;
  final String reason;
  const _Question(this.text, this.options, this.correct, this.reason);
}

class _Room {
  final String id;
  final List<_Question> questions;
  final Map<String, Map<String, dynamic>> players;
  final answers = <String, Map<String, dynamic>>{};
  bool started = false;
  bool paused = false;
  bool finished = false;
  _Pulse? pulse;
  _Room(this.id, this.questions, String name)
    : players = {
        'host': {'id': 'host', 'name': name, 'score': 0, 'isBot': false},
      };
  Map<String, dynamic> toJson() => {
    'roomId': id,
    'hostId': 'host',
    'phase': finished
        ? 'results'
        : paused
        ? 'paused'
        : started
        ? 'quiz'
        : 'lobby',
    'questionCount': questions.length,
    'players': players.values.toList(),
  };
}

class _Pulse {
  final String id;
  final String question;
  final List<String> options;
  final votes = <String, int>{};
  bool isOpen = true;
  _Pulse(this.id, this.question, this.options);
  Map<String, dynamic> toJson(String playerId) => {
    'id': id,
    'question': question,
    'options': options,
    'isOpen': isOpen,
    'myVote': votes[playerId],
    'counts': [
      for (var i = 0; i < options.length; i++)
        votes.values.where((v) => v == i).length,
    ],
  };
}
