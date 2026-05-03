import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/mood_result.dart';

class ApiService {
  // emulator Android → localhost
  static const String baseUrl = "http://10.0.2.2:8000";

  static Future<MoodResult> predictMood(String text) async {
    final response = await http.post(
      Uri.parse("$baseUrl/predict"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"text": text}),
    );

    if (response.statusCode == 200) {
      return MoodResult.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to predict mood");
    }
  }
}