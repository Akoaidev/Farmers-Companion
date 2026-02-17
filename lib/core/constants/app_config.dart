class AppConfig {
  AppConfig._();

  // Hugging Face Inference API
  static const String hfBaseUrl = 'https://api-inference.huggingface.co/models';
  static const String hfDefaultModel = 'mistralai/Mistral-7B-Instruct-v0.3';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectionCheckInterval = Duration(seconds: 10);

  // Limits
  static const int maxChatHistoryLength = 50;
  static const int maxOfflineCrops = 20;
  static const int maxQueryLength = 500;

  // Database
  static const String dbName = 'farmers_companion.db';
  static const int dbVersion = 1;
}
