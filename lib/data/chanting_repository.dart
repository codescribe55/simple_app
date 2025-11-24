import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class ChantingRepository {
  static const String baseUrl = "https://simple-43ay.onrender.com/chanting";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// ---------------------------------------------------------
  /// 🔐 GET SAVED JWT TOKEN
  /// ---------------------------------------------------------
  Future<String?> _getToken() async {
    return await _storage.read(key: "token");
  }

  /// ---------------------------------------------------------
  /// 🧘 ADD CHANT ENTRY (rounds + optional selected date)
  /// ---------------------------------------------------------
  Future<Map<String, dynamic>> addChant({
    required int rounds,
    DateTime? chantDate,
  }) async {
    final token = await _getToken();
    if (token == null) throw Exception("Not logged in");

    final body = {
      "rounds": rounds,
      if (chantDate != null)
        "chant_date": chantDate.toIso8601String(), // ✅ Send selected date
    };

    final response = await http.post(
      Uri.parse("$baseUrl/add"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      return data; // includes: entry + streaks
    } else {
      throw Exception(data["message"] ?? "Failed to add chant");
    }
  }

  /// ---------------------------------------------------------
  /// 📊 GET MY TOTAL SUMMARY + DAILY ENTRIES + STREAKS
  /// ---------------------------------------------------------
  Future<Map<String, dynamic>> getSummary() async {
    final token = await _getToken();
    if (token == null) throw Exception("Not logged in");

    final response = await http.get(
      Uri.parse("$baseUrl/summary"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }

  /// ---------------------------------------------------------
  /// 🏆 GET LEADERBOARD (public endpoint)
  /// ---------------------------------------------------------
  Future<List<dynamic>> getLeaderboard() async {
    final response = await http.get(Uri.parse("$baseUrl/leaderboard"));

    final data = jsonDecode(response.body);
    return data["data"];
  }
}
