import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class NameRepository {
  static const String baseUrl = "http://192.168.1.9:3000/auth/register-name";

  /// Sends username + idToken to backend
  Future<bool> registerUserName(String username) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      final idToken = await user?.getIdToken();

      if (idToken == null) throw Exception("Failed to get Firebase ID token");

      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'idToken': idToken, 'username': username}),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        print("✅ Username saved successfully");
        return true;
      } else {
        print("❌ Backend error: ${data['message']}");
        throw Exception(data['message'] ?? "Failed to save username");
      }
    } catch (e) {
      print("⚠️ Error registering username: $e");
      rethrow;
    }
  }
}
