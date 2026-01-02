import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api.dart';

class AuthService {
  static int? userId; // simple student session in memory

  static Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("${Api.baseUrl}/login.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email.trim(),
        "password": password.trim(),
      }),
    );

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      userId = int.parse(data["user_id"].toString());
      return true;
    }
    return false;
  }

  static Future<bool> register(String email, String password) async {
    final response = await http.post(
      Uri.parse("${Api.baseUrl}/register.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email.trim(),
        "password": password.trim(),
      }),
    );

    final data = jsonDecode(response.body);
    return data["success"] == true;
  }

  static void logout() {
    userId = null;
  }
}
