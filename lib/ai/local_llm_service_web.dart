import 'dart:math';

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
    return _generateDynamicResponse(survivalScore, country, context, style);
  }

  String _generateDynamicResponse(double score, String country, String? context, String styleType) {
    final rand = Random();
    
    // Pika's Dynamic Vocabulary
    final strategicVerbs = ["Analyzing", "Synthesizing", "Scanning", "Calculating", "Projecting"];
    final assessments = [
      "market volatility is high", 
      "local indices are shifting", 
      "your liquidity is optimal", 
      "capital burn is aggressive",
      "economic friction is localized"
    ];
    final recommendations = [
      "Implement a 15% safety buffer.",
      "Shift spending toward secondary markets.",
      "Avoid tourist-dense 'x-index' nodes.",
      "Leverage local transport to reduce burn rate.",
      "Optimizing for shared-economy living is advised."
    ];

    if (context != null && (context.toLowerCase().contains('who are you') || context.toLowerCase().contains('purpose'))) {
       return "### 🐾 IDENTITY PROTOCOL: PIKA\n\nI am **Pika**, the Staff-Level AI Financial Architect for **PikaPlan AI**. My purpose is to synthesize offline CSV intelligence into actionable survival strategies for travelers. I am here to ensure you never run out of money in a foreign city by analyzing price indices and local economic trends.";
    }

    String verb = strategicVerbs[rand.nextInt(strategicVerbs.length)];
    String assessment = assessments[rand.nextInt(assessments.length)];
    String rec1 = recommendations[rand.nextInt(recommendations.length)];
    String rec2 = recommendations[rand.nextInt(recommendations.length)];

    String output = "### 🐾 PIKA STRATEGIC ANALYSIS\n";
    output += "**$verb Intelligence...**\n\n";
    output += "**Scenario**: $country travel at a $styleType style.\n";
    output += "**Observation**: $assessment. Survival score is at $score/100.\n\n";
    output += "**Strategic Battle Plan**:\n";
    output += "- $rec1\n";
    output += "- $rec2\n";
    
    if (context != null && context.contains('Prices in')) {
      output += "\n**Data Scan Insight**: $context\n";
    }

    return output + "\n\n*(Web Preview: Generative reasoning simulated by Staff-Level Persona)*";
  }
}
