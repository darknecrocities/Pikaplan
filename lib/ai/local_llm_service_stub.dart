class LocalLLMService {
  Future<bool> initialize() async {
    return false;
  }

  Future<String> generateReasoning({
    required String country,
    required double budget,
    required int days,
    required String style,
    required double survivalScore,
    String? context,
  }) async {
    return "AI Reasoning requires a local GGUF model.";
  }
}
