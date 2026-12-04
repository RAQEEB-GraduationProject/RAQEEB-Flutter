import 'package:http/http.dart' as http;
import '../core/api_config.dart';
import 'auth_service.dart';

class ApiService {
  final AuthService _authService = AuthService();

  Future<http.Response> get(String endpoint) async {
    final token = await _authService.token;

    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}$endpoint'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 401) {
      await _authService.logout();
    }

    return response;
  }
}
