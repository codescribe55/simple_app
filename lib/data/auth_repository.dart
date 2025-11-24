import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:simple/services/base_url.dart';

class AuthRepository {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();


  Future<bool> signUp({
    required String phone,
    required String mpin,
    String? fullName,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "phone": phone,
          "mpin": mpin,
          "full_name": fullName,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["success"] == true) {
        // No token returned during registration → only create user
        return true;
      }

      throw Exception(data["message"] ?? "Sign up failed");
    } catch (e) {
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔵 LOGIN (phone + mpin)
  // ---------------------------------------------------------------------------
  Future<bool> loginWithMpin({
    required String phone,
    required String mpin,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "phone": phone,
          "mpin": mpin,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["success"] == true) {
        await _storage.write(key: 'token', value: data["token"]);
        await _storage.write(key: 'user_id', value: data["user"]["user_id"].toString());
        await _storage.write(key: 'phone', value: data["user"]["phone"]);
        await _storage.write(key: 'full_name', value: data["user"]["full_name"]);
        return true;
      }

      throw Exception(data["message"] ?? "Invalid phone or MPIN");
    } catch (e) {
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔵 Validate stored session
  // ---------------------------------------------------------------------------
  Future<bool> validateSession() async {
    try {
      final token = await _storage.read(key: "token");
      if (token == null) return false;

      final response = await http.get(
        Uri.parse("$baseUrl/auth/validate-session"),
        headers: {"Authorization": "Bearer $token"},
      );

      final data = jsonDecode(response.body);

      return data["success"] == true;
    } catch (e) {
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔵 Check Login Status
  // ---------------------------------------------------------------------------
  Future<bool> isLoggedIn() async {
    final token = await _storage.read(key: 'token');
    return token != null;
  }

  // ---------------------------------------------------------------------------
  // 🔵 Logout
  // ---------------------------------------------------------------------------
  Future<void> logout() async {
    await _storage.deleteAll();
  }
}
