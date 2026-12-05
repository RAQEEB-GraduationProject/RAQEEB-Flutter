import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../core/api_config.dart';
import 'api_exception.dart';
import 'auth_service.dart';

/// Single place that talks to the RAQEEB backend.
///
/// - Adds `Authorization: Bearer <token>` to every request.
/// - Unwraps the backend envelope `{ success, data, message, errorCode, errors }`
///   and returns only `data`.
/// - 401 → clears the session and throws [UnauthorizedException] (go to Login).
/// - Other errors → throws [ApiException] with the backend `message`.
/// - No internet / timeout → [ApiException] with statusCode 0.
class ApiService {
  final AuthService _authService = AuthService();

  /// GET `endpoint` (e.g. `/api/Symptoms`) and return `data`.
  Future<dynamic> getData(String endpoint, {Map<String, String>? query}) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$endpoint').replace(queryParameters: query);
    return _send(() async => http.get(uri, headers: await _headers()));
  }

  /// POST `body` (encoded as JSON) to `endpoint` and return `data`.
  Future<dynamic> postData(String endpoint, Object body) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    return _send(() async => http.post(uri, headers: await _headers(), body: jsonEncode(body)));
  }

  /// Old helper kept for compatibility: returns the raw response.
  Future<http.Response> get(String endpoint) async {
    final response = await http
        .get(Uri.parse('${ApiConfig.baseUrl}$endpoint'), headers: await _headers())
        .timeout(ApiConfig.timeout);

    if (response.statusCode == 401) {
      await _authService.logout();
    }

    return response;
  }

  Future<Map<String, String>> _headers() async {
    final token = await _authService.token;
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<dynamic> _send(Future<http.Response> Function() request) async {
    http.Response response;

    try {
      response = await request().timeout(ApiConfig.timeout);
    } on SocketException {
      throw const ApiException(
          statusCode: 0, message: 'Cannot reach the server. Check your internet connection.');
    } on TimeoutException {
      throw const ApiException(
          statusCode: 0, message: 'The server is taking too long to answer. Please try again.');
    } on http.ClientException {
      throw const ApiException(
          statusCode: 0, message: 'Cannot reach the server. Check your internet connection.');
    }

    if (response.statusCode == 401) {
      await _authService.logout();
      throw const UnauthorizedException();
    }

    Map<String, dynamic>? json;
    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is Map<String, dynamic>) json = decoded;
    } catch (_) {
      json = null;
    }

    final ok = response.statusCode >= 200 && response.statusCode < 300;

    if (ok && json != null && json['success'] != false) {
      return json['data'];
    }

    throw ApiException(
      statusCode: response.statusCode,
      errorCode: json?['errorCode'] as String?,
      message: (json?['message'] as String?) ??
          (response.statusCode == 403
              ? 'You do not have access to this information.'
              : 'Something went wrong (${response.statusCode}).'),
      errors: ((json?['errors'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map((e) => ApiFieldError('${e['field'] ?? ''}', '${e['message'] ?? ''}'))
          .toList(),
    );
  }
}
