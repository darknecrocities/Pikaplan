import 'package:flutter/material.dart';
import '../../theme/pika_colors.dart';
import '../../data/city_repository.dart';
import '../../models/data_models.dart';
import '../../engine/price_mapping.dart';
import '../widgets/glass_card.dart';

class PriceIntelligenceScreen extends StatefulWidget {
  const PriceIntelligenceScreen({super.key});

  @override
  State<PriceIntelligenceScreen> createState() => _PriceIntelligenceScreenState();
}

class _PriceIntelligenceScreenState extends State<PriceIntelligenceScreen> {
  final _cityRepo = CityRepository();
  CityCost? _selectedCity;
  String _filterQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      appBar: AppBar(
        title: const Text('Price Intelligence'),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
           _buildSearchHeader(),
           if (_selectedCity != null) ...[
             _buildCategoryFilter(),
             Expanded(child: _buildPriceGrid()),
           ] else
             _buildInitialState(),
        ],
      ),
    );
  }

  Widget _buildSearchHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: Autocomplete<CityCost>(
          displayStringForOption: (city) => "${city.city}, ${city.country}",
          optionsBuilder: (textEditingValue) async {
            if (textEditingValue.text.length < 2) return [];
            return await _cityRepo.searchCities(textEditingValue.text);
          },
          onSelected: (city) => setState(() => _selectedCity = city),
          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: const InputDecoration(
                hintText: "Target City (5 limits)...",
                prefixIcon: Icon(Icons.location_on_outlined, color: PikaColors.primary),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: TextField(
        onChanged: (v) => setState(() => _filterQuery = v.toLowerCase()),
        decoration: InputDecoration(
          hintText: "Filter Products (e.g. Coffee, Milk)",
          filled: true,
          fillColor: PikaColors.primary.withOpacity(0.05),
          prefixIcon: const Icon(Icons.search, size: 20),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget _buildPriceGrid() {
    final Map<String, double> rawData = _selectedCity!.prices;
    final List<MapEntry<String, String>> items = PriceMapping.columnLabels.entries
        .where((e) => e.value.toLowerCase().contains(_filterQuery))
        .toList();

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final price = rawData[item.key];

        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              children: [
                Expanded(
                  child: Text(item.value, style: const TextStyle(fontWeight: FontWeight.w600, color: PikaColors.textMain)),
                ),
                Text(
                  "\$${price?.toStringAsFixed(2) ?? '0.00'}",
                  style: const TextStyle(fontWeight: FontWeight.w900, color: PikaColors.primary, fontSize: 18),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInitialState() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.travel_explore, size: 80, color: PikaColors.primary.withOpacity(0.1)),
            const SizedBox(height: 15),
            const Text("Deploy scanner to a city", style: TextStyle(color: PikaColors.textDim, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
