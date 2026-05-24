import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:aula2_1/services/session_service.dart';

class AuthService {
  static const String _baseUrl = "https://api.liliaborges.com.br/api/auth";

  Future<String> login(String email, String senha) async {
    final url = Uri.parse('$_baseUrl/login');
    final response = await http.post(
      url,
      headers: {'content-Type': 'application/json'},
      body: jsonEncode({"email": email, "password": senha}),
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final Map<String, dynamic> dados = jsonDecode(response.body);
      final token = dados['access_token'];
      // salva o token e o email do usuário
      await SessionService().salvarToken(token);
      await SessionService().salvarEmail(email);
      return token.toString();
    }
    return '';
  }
}