import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jwt_decode/jwt_decode.dart';
import 'package:login_app/core/env.dart';

class AuthRepository {
  Future<Map<String, dynamic>> loginWithUsernamePassword(
      String username, String password) async {
    final url = Uri.parse('https://${Env.domain}/oauth/token');
    print("DEBUG Auth0 URL: https://${Env.domain}/oauth/token");

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "grant_type": "password",
        "username": username,
        "password": password,
        "audience": "https://${Env.domain}/api/v2/",
        "client_id": Env.clientId,
        "scope": "openid profile email",
        "connection": Env.connection,
        "client_secret": Env.clientSecret, 
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final idToken = data['id_token'];
      final profile = Jwt.parseJwt(idToken);

      return {
        "id_token": idToken,
        "profile": profile,
      };
    } else {
      throw Exception("Login failed: ${response.body}");
    }
  }
}