import '../models/data_models.dart';

class BudgetCalculator {
  static Map<String, double> estimateDailyCosts(CityCost city, String style) {
    double multiplier = 1.0;
    if (style == 'budget') multiplier = 0.7;
    if (style == 'luxury') multiplier = 2.5;

    // Mapping x column indices to categories
    double foodPerDay = ((city.prices['x1'] ?? 10.0) * 2 + (city.prices['x3'] ?? 7.0)) * multiplier;
    double transportPerDay = ((city.prices['x28'] ?? 2.0) * 2 + (city.prices['x31'] ?? 1.5)) * multiplier;
    
    // Rent equivalent (shared for travelers)
    double rentPerDay = ((city.prices['x48'] ?? 1000.0) / 30.0) * multiplier;

    return {
      'food': foodPerDay,
      'transport': transportPerDay,
      'accommodation': rentPerDay,
      'total': foodPerDay + transportPerDay + rentPerDay,
    };
  }

  static double calculateSurvivalScore(double budget, int days, CityCost city, String style) {
    final dailyEstimate = estimateDailyCosts(city, style);
    final totalNeeded = dailyEstimate['total']! * days;

    if (budget >= totalNeeded) {
      double ratio = budget / totalNeeded;
      return (ratio * 50 + 50).clamp(0, 100);
    } else {
      double ratio = budget / totalNeeded;
      return (ratio * 100).clamp(0, 100);
    }
  }

  static String getRiskLevel(double score) {
    if (score >= 80) return 'SAFE';
    if (score >= 50) return 'MODERATE';
    return 'HIGH';
  }
}

class IndexAnalyzer {
  static double calculateAffordability(MacroIndex index) {
    // purchasing power / (coi + rent)
    return (index.purchasingPowerIndex / index.costOfLivingIndex) * 100;
  }
}
