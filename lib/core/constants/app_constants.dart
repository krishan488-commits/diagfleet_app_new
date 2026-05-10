// lib/core/services/openai_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenAIService {
  // 🔥 PASTE YOUR REAL OPENAI API KEY HERE
  static const String apiKey =
      'sk-proj-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';

  // ✅ Recommended Working Model
  static const String model = 'gpt-4o-mini';

  // ✅ API URL
  static const String baseUrl =
      'https://api.openai.com/v1/chat/completions';

  // ✅ Send Message Function
  static Future<String> sendMessage(String message) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          "model": model,
          "messages": [
            {
              "role": "system",
              "content":
                  "You are DiagFleet Healthcare Assistant."
            },
            {
              "role": "user",
              "content": message,
            }
          ],
          "temperature": 0.7,
          "max_tokens": 500,
        }),
      );

      // ✅ SUCCESS
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data['choices'][0]['message']['content']
            .toString()
            .trim();
      }

      // ❌ ERROR
      else {
        return '''
ERROR : ${response.statusCode}

${response.body}
''';
      }
    } catch (e) {
      return 'EXCEPTION : $e';
    }
  }
}