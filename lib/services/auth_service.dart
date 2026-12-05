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
          .timeout(ApiConfig.timeout);

      final json = jsonDecode(utf8.decode(res.bodyBytes));

      if (res.statusCode == 200 && json['success'] == true) {
        final data = json['data'];
        // Start from a clean session (e.g. another account was logged in before).
        await _storage.deleteAll();
        await _storage.write(key: 'token', value: data['token']);
        await _storage.write(key: 'expiration', value: data['expiration']?.toString());
        await _storage.write(key: 'patientId', value: data['patientId']); // null for caregivers
        await _storage.write(key: 'fullName', value: data['fullName'] ?? data['userName']);
        await _storage.write(key: 'userName', value: data['userName']);
        await _storage.write(key: 'hospitalName', value: data['hospitalName']);
        await _storage.write(key: 'role', value: asCaregiver ? 'Caregiver' : 'Patient');
        return null;
      }
      return json['message'] ?? 'Login failed.'; // 401 / 403 / 429 messages from the server
    } catch (_) {
      return 'Cannot reach the server. Check your internet connection.';
    }
  }

  Future<String?> get token => _storage.read(key: 'token');

  /// Patient profile id from login (null for caregivers → see PatientService.resolvePatientId).
  Future<String?> get patientId => _storage.read(key: 'patientId');

  /// Remember the patient a caregiver is currently looking after
  /// (chosen in the patient switcher, from GET /api/Caregivers/me/patients).
  Future<void> savePatientId(String id) => _storage.write(key: 'patientId', value: id);

  /// Caregiver: forget the selected patient.
  Future<void> clearPatientId() => _storage.delete(key: 'patientId');

  /// Full name (or username) of the logged-in account.
  Future<String?> get fullName => _storage.read(key: 'fullName');

  Future<String?> get hospitalName => _storage.read(key: 'hospitalName');

  /// "Patient" or "Caregiver".
  Future<String?> get role => _storage.read(key: 'role');

  /// True while a token exists and has not expired (tokens last 7 days).
  Future<bool> get hasValidSession async {
    final t = await token;
    if (t == null || t.isEmpty) return false;
    final exp = DateTime.tryParse(await _storage.read(key: 'expiration') ?? '');
    return exp == null || exp.isAfter(DateTime.now().toUtc());
  }

  Future<void> logout() => _storage.deleteAll();
}
