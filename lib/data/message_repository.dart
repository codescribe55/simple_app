import 'dart:convert';
import 'package:http/http.dart' as http;

class MessageRepository {
final String baseUrl = 'http://169.254.180.125:3000/messages';

  Future<void> addMessage(String content) async {
    final response = await http.post(
      Uri.parse('$baseUrl/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'content': content}),
    );
    if (response.statusCode != 200) throw Exception('Failed to save message');
  }
}
