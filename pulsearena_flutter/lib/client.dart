import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'demo/demo_backend.dart';

const kDefaultServerUrl = 'http://10.0.2.2:8080';

class ServerException implements Exception {
  final String message;
  const ServerException(this.message);
  @override
  String toString() => message;
}

/// The only transport used by the protocol. Demo mode stays on this device.
class ServerClient {
  ServerClient._();
  static final instance = ServerClient._();
  String baseUrl = kDefaultServerUrl;
  bool useDemo = true;
  final _demo = DemoBackend();

  Future<Map<String, dynamic>> get(String path) => _request('GET', path);
  Future<Map<String, dynamic>> post(
    String path, [
    Map<String, dynamic>? body,
  ]) => _request('POST', path, body ?? {});
  Future<Map<String, dynamic>> put(String path, Map<String, dynamic> body) =>
      _request('PUT', path, body);

  Future<Map<String, dynamic>> _request(
    String method,
    String path, [
    Map<String, dynamic>? body,
  ]) async {
    if (useDemo) {
      try {
        return _demo.request(method, path, body ?? {});
      } on StateError catch (e) {
        throw ServerException(e.message);
      }
    }
    try {
      final uri = Uri.parse('${baseUrl.replaceFirst(RegExp(r'/+$'), '')}$path');
      final request = http.Request(method, uri)
        ..headers['Content-Type'] = 'application/json';
      if (body != null) request.body = jsonEncode(body);
      final response = await http.Response.fromStream(
        await request.send().timeout(const Duration(seconds: 8)),
      ).timeout(const Duration(seconds: 8));
      final decoded = response.body.isEmpty
          ? <String, dynamic>{}
          : jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const ServerException('Invalid response from the server');
      }
      if (response.statusCode >= 400) {
        throw ServerException(
          decoded['error']?.toString() ?? 'Server error ${response.statusCode}',
        );
      }
      return decoded;
    } on ServerException {
      rethrow;
    } on TimeoutException {
      throw const ServerException('The server took too long to respond');
    } on FormatException {
      throw const ServerException('Invalid response from the server');
    } catch (_) {
      throw const ServerException(
        'Cannot reach the server. Check the URL and connection.',
      );
    }
  }
}
