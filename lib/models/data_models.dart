class CityCost {
  final String city;
  final String country;
  final Map<String, double> prices; // Changed from indices to prices for semantic clarity
  final double dataQuality;

  CityCost({
    required this.city,
    required this.country,
    required this.prices,
    required this.dataQuality,
  });

  Map<String, dynamic> toMap() {
    return {
      'city': city,
      'country': country,
      'data_quality': dataQuality,
      ...prices,
    };
  }

  factory CityCost.fromMap(Map<String, dynamic> map) {
    final Map<String, double> prcs = {};
    for (int i = 1; i <= 55; i++) {
      prcs['x$i'] = (map['x$i'] ?? 0.0).toDouble();
    }
    return CityCost(
      city: map['city'],
      country: map['country'],
      dataQuality: (map['data_quality'] ?? 0.0).toDouble(),
      prices: prcs,
    );
  }
}

class MacroIndex {
  final String country;
  final double costOfLivingIndex;
  final double rentIndex;
  final double groceriesIndex;
  final double purchasingPowerIndex;
  final String continent;
  final int year;

  MacroIndex({
    required this.country,
    required this.costOfLivingIndex,
    required this.rentIndex,
    required this.groceriesIndex,
    required this.purchasingPowerIndex,
    required this.continent,
    required this.year,
  });

  Map<String, dynamic> toMap() {
    return {
      'country': country,
      'cost_of_living_index': costOfLivingIndex,
      'rent_index': rentIndex,
      'groceries_index': groceriesIndex,
      'local_purchasing_power_index': purchasingPowerIndex,
      'continent': continent,
      'year': year,
    };
  }

  factory MacroIndex.fromMap(Map<String, dynamic> map) {
    return MacroIndex(
      country: map['country'],
      costOfLivingIndex: (map['cost_of_living_index'] ?? 0.0).toDouble(),
      rentIndex: (map['rent_index'] ?? 0.0).toDouble(),
      groceriesIndex: (map['groceries_index'] ?? 0.0).toDouble(),
      purchasingPowerIndex: (map['local_purchasing_power_index'] ?? 0.0).toDouble(),
      continent: map['continent'] ?? 'Unknown',
      year: map['year'] ?? 2026,
    );
  }
}
