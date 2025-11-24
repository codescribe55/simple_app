import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class LeaderboardRepository {
  static const String baseUrl = "https://simple-43ay.onrender.com/chanting";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> _getToken() async {
    return await _storage.read(key: "token");
  }

  /// -----------------------
  /// LEADERBOARD
  /// -----------------------
  Future<List<Map<String, dynamic>>> fetchLeaderboardData() async {
    final response = await http.get(Uri.parse("$baseUrl/leaderboard"));

    final data = jsonDecode(response.body);

    if (data['success'] == true) {
      return List<Map<String, dynamic>>.from(data['data']);
    } else {
      throw Exception(data['message'] ?? "Leaderboard failed");
    }
  }

  /// -----------------------
  /// SUMMARY (needs token)
  /// -----------------------
  Future<Map<String, dynamic>> fetchSummary() async {
    final token = await _getToken();
    if (token == null) throw Exception("Not logged in");

    final response = await http.get(
      Uri.parse("$baseUrl/summary"),
      headers: {"Authorization": "Bearer $token"},
    );

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      return data;
    } else {
      throw Exception(data["message"] ?? "Summary fetch failed");
    }
  }
}
