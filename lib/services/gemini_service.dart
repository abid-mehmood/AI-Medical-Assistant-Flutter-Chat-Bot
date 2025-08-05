import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  static const String _baseUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent';

  String get _apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';

  Future<String> getMedicalAdvice(String symptoms) async {
    if (_apiKey.isEmpty) {
      throw Exception('Gemini API key not found. Please add your API key to .env file');
    }

    const String medicalPrompt = '''
You are a medical assistant AI. Based on the symptoms provided, suggest possible conditions and general recommendations. 

IMPORTANT DISCLAIMERS:
- This is NOT a medical diagnosis
- Always recommend consulting a healthcare professional
- Suggest general wellness measures and when to seek immediate care
- Do not recommend specific prescription medications without proper medical consultation

Please provide:
1. Possible conditions (with disclaimers)
2. General care recommendations
3. When to seek medical attention
4. Emergency warning signs to watch for

Symptoms: ''';

    final requestBody = {
      'contents': [
        {
          'parts': [
            {
              'text': '$medicalPrompt$symptoms'
            }
          ]
        }
      ],
      'generationConfig': {
        'temperature': 0.7,
        'topK': 40,
        'topP': 0.95,
        'maxOutputTokens': 1024,
      }
    };

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl?key=$_apiKey'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        if (responseData['candidates'] != null &&
            responseData['candidates'].isNotEmpty) {
          return responseData['candidates'][0]['content']['parts'][0]['text'];
        } else {
          throw Exception('No response generated');
        }
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception('API Error: ${errorData['error']['message']}');
      }
    } catch (e) {
      throw Exception('Failed to get medical advice: $e');
    }
  }
}
