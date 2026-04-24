import '../data/city_repository.dart';
import '../models/data_models.dart';
import '../engine/price_mapping.dart';

class RAGService {
  final CityRepository _cityRepo = CityRepository();

  /// Simulates ChromaDB retrieval by performing a deep-scan on city data
  /// and building a knowledge context string for the LLM.
  Future<String> retrieveContext(String query, CityCost? activeCity) async {
    if (activeCity == null) return "No target geography selected for context retrieval.";

    // 1. Semantic Filter (Keyword matching against cost-of-living categories)
    List<String> relevantIndices = [];
    final lowerQuery = query.toLowerCase();

    PriceMapping.columnLabels.forEach((id, label) {
      if (lowerQuery.contains(label.toLowerCase().split(' ').first)) {
        relevantIndices.add(id);
      }
    });

    // 2. Data Synthesis
    String contextStr = "REGIONAL INTELLIGENCE: ${activeCity.city}, ${activeCity.country}\n";
    
    if (relevantIndices.isEmpty) {
      // Fallback: Provide general macro indices if no specific categories match
      contextStr += "General Market Data: Meal: \$${activeCity.prices['x1']}, Milk: \$${activeCity.prices['x9']}, Rent: \$${activeCity.prices['x48']}.";
    } else {
      contextStr += "Focused Index Scan:\n";
      for (var id in relevantIndices.take(5)) {
        contextStr += "- ${PriceMapping.columnLabels[id]}: \$${activeCity.prices[id]}\n";
      }
    }

    return contextStr;
  }
}
