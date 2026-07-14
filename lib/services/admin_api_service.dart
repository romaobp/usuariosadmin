import 'dart:convert';
import 'package:http/http.dart' as http;

class AdminApiService {
  static const String _baseUrl =
      'https://pvjlpzszzgawatmpklko.supabase.co';
  static const String _serviceRoleKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InB2amxwenN6emdhd2F0bXBrbGtvIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc3NjAxMDM0NCwiZXhwIjoyMDkxNTg2MzQ0fQ.SlIvuy9WSre8fYgrDSHtXlXGontH4BbZirVJzItLy2s';

  /// Creates a user in auth.users via the Supabase Admin API.
  /// Returns the UUID of the created user.
  Future<String> createAuthUser({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$_baseUrl/auth/v1/admin/users');

    final response = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_serviceRoleKey',
        'apikey': _serviceRoleKey,
      },
      body: jsonEncode({
        'email': email,
        'password': password,
        'email_confirm': true,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final id = data['id'] as String?;
      if (id == null || id.isEmpty) {
        throw Exception('No se recibió UUID del usuario creado.');
      }
      return id;
    } else {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final message = body['msg'] ?? body['message'] ?? body['error_description'] ?? 'Error desconocido';
      throw Exception('Error al crear usuario en auth: $message');
    }
  }
}
