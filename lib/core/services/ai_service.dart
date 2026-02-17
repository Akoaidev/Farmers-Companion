import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_config.dart';

class AiService {
  final String _apiToken;
  final String _model;

  AiService({
    required String apiToken,
    String model = AppConfig.hfDefaultModel,
  })  : _apiToken = apiToken,
        _model = model;

  /// Sends a prompt to Hugging Face Inference API and returns the response.
  /// Falls back to offline knowledge base if API is unavailable.
  Future<String> getResponse(String userMessage,
      {String? systemContext}) async {
    try {
      final prompt = _buildPrompt(userMessage, systemContext: systemContext);
      final response = await http
          .post(
            Uri.parse('${AppConfig.hfBaseUrl}/$_model'),
            headers: {
              'Authorization': 'Bearer $_apiToken',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'inputs': prompt,
              'parameters': {
                'max_new_tokens': 512,
                'temperature': 0.7,
                'return_full_text': false,
              },
            }),
          )
          .timeout(AppConfig.apiTimeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is List && data.isNotEmpty) {
          return _cleanResponse(data[0]['generated_text'] ?? '');
        }
      }

      // Model loading — HF free tier cold starts
      if (response.statusCode == 503) {
        return 'The AI model is warming up. Please try again in a moment.';
      }

      return _fallbackResponse(userMessage);
    } catch (e) {
      return _fallbackResponse(userMessage);
    }
  }

  String _buildPrompt(String userMessage, {String? systemContext}) {
    final system = systemContext ??
        'You are Farmer\'s Companion, an AI farming assistant. '
            'Give practical, clear advice for smallholder farmers. '
            'Use simple language. If unsure, say so honestly. '
            'Always remind users to verify with local agricultural experts.';

    return '<s>[INST] $system\n\nUser question: $userMessage [/INST]';
  }

  String _cleanResponse(String response) {
    return response.trim();
  }

  String _fallbackResponse(String userMessage) {
    return 'I\'m unable to connect to the AI service right now. '
        'Try checking the offline knowledge base, or ask again when '
        'you have an internet connection.';
  }
}
