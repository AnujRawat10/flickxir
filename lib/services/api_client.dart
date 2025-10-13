import 'dart:async';   // <-- for TimeoutException
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int? statusCode;
  final String message;
  ApiException(this.message, {this.statusCode});
  @override
  String toString() => 'ApiException($statusCode): $message';
}

class ApiClient {
  static const String baseUrl = 'https://flickxir.onrender.com';
  final http.Client _client;
  ApiClient([http.Client? c]) : _client = c ?? http.Client();

  Uri _u(String path) => Uri.parse('$baseUrl$path');

  Future<Map<String, dynamic>> postJson(
    String path, {
    required Map<String, dynamic> body,
    Duration timeout = const Duration(seconds: 20),
    Map<String, String>? headers,
  }) async {
    int attempts = 0;
    ApiException? last;

    while (attempts < 3) {
      attempts++;
      try {
        final res = await _client
            .post(
              _u(path),
              headers: {
                HttpHeaders.contentTypeHeader: 'application/json',
                if (headers != null) ...headers,
              },
              body: jsonEncode(body),
            )
            .timeout(timeout);

        final status = res.statusCode;
        final contentType = res.headers['content-type'] ?? '';
        final isJson = contentType.toLowerCase().contains('application/json') ||
            contentType.toLowerCase().contains('application/problem+json');

        Map<String, dynamic> json = {};
        if (res.body.isNotEmpty && isJson) {
          try {
            final decoded = jsonDecode(res.body);
            if (decoded is Map<String, dynamic>) json = decoded;
          } catch (_) {
            // ignore bad JSON when server mislabels
          }
        }

        if (status >= 200 && status < 300) return json;

        String msg;
        if (isJson && json.isNotEmpty) {
          msg = (json['message'] ?? json['error'] ?? 'HTTP $status').toString();
        } else {
          final snippet = res.body.trim().replaceAll(RegExp(r'\s+'), ' ');
          msg = snippet.isEmpty ? 'HTTP $status' : 'HTTP $status: ${_ellipsize(snippet, 120)}';
        }

        // retry transient server errors
        if (status == 502 || status == 503 || status == 504) {
          last = ApiException(msg, statusCode: status);
          await Future.delayed(Duration(seconds: 1 << (attempts - 1))); // 1s,2s,4s
          continue;
        }

        throw ApiException(msg, statusCode: status);
      } on SocketException {
        last = ApiException('Network error. Check your internet connection.');
      } on TimeoutException {
        last = ApiException('Request timed out. Please try again.');
      } on ApiException catch (e) {
        last = e;
      } catch (e) {
        last = ApiException('Unexpected error: $e');
      }

      if (attempts >= 3) break;
    }
    throw last ?? ApiException('Request failed');
  }

  static String _ellipsize(String s, int max) =>
      s.length <= max ? s : '${s.substring(0, max)}…';

  void close() => _client.close();
}
