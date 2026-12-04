import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../core/api_config.dart';

class AuthService {
  final _storage = const FlutterSecureStorage();

  /// Returns null on success, or the error message to show.
  Future<String?> login(String userName, String password, {bool asCaregiver = false}) async {
    try {
      final res = await http
          .post(
            Uri.parse('${ApiConfig.baseUrl}/api/Auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'userName': userName.trim(),
              'password': password,
              'loginAs': asCaregiver ? 'Caregiver' : 'Patient',
            }),
          )
          .timeout(const Duration(seconds: 20));

      final json = jsonDecode(res.body);

      if (res.statusCode == 200 && json['success'] == true) {
        final data = json['data'];
        await _storage.write(key: 'token', value: data['token']);
        await _storage.write(key: 'patientId', value: data['patientId']); // null for caregivers
        await _storage.write(key: 'fullName', value: data['fullName'] ?? data['userName']);
        return null;
      }
      return json['message'] ?? 'Login failed.';   // 401 / 403 / 429 messages from the server
    } catch (_) {
      return 'Cannot reach the server. Check your internet connection.';
    }
  }

  Future<String?> get token => _storage.read(key: 'token');

  Future<void> logout() => _storage.deleteAll();
}
