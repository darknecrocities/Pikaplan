import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/pika_colors.dart';
import '../../providers/trip_provider.dart';
import '../../data/city_repository.dart';
import '../../models/data_models.dart';
import '../widgets/glass_card.dart';

class TripPlannerScreen extends ConsumerStatefulWidget {
  const TripPlannerScreen({super.key});

  @override
  ConsumerState<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends ConsumerState<TripPlannerScreen> {
  final _cityRepo = CityRepository();
  final _budgetController = TextEditingController();
  final _daysController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final trip = ref.read(tripProvider);
    _budgetController.text = trip.budget.toString();
    _daysController.text = trip.days.toString();
  }

  @override
  Widget build(BuildContext context) {
    final trip = ref.watch(tripProvider);

    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      appBar: AppBar(
        title: const Text('Design Your Mission'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("Target Geography"),
            const SizedBox(height: 12),
            _buildCitySearch(trip),
            const SizedBox(height: 30),
            _buildSectionHeader("Mission Constraints"),
            const SizedBox(height: 12),
            _buildInputCards(),
            const SizedBox(height: 30),
            _buildSectionHeader("Operation Style"),
            const SizedBox(height: 12),
            _buildStyleSelector(trip),
            const SizedBox(height: 40),
            _buildActionButtons(trip),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        color: PikaColors.primary,
        letterSpacing: 2,
      ),
    ).animate().fadeIn().slideX(begin: -0.1, end: 0);
  }

  Widget _buildCitySearch(TripState trip) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Autocomplete<CityCost>(
        displayStringForOption: (city) => "${city.city ?? 'Unknown'}, ${city.country ?? 'Unknown'}",
        optionsBuilder: (textEditingValue) async {
          if (textEditingValue.text.trim().length < 2) return [];
          try {
            final results = await _cityRepo.searchCities(textEditingValue.text.trim());
            return results;
          } catch (e) {
            return [];
          }
        },
        onSelected: (city) => ref.read(tripProvider.notifier).updateCity(city),
        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
          return TextField(
            controller: controller,
            focusNode: focusNode,
            style: const TextStyle(fontWeight: FontWeight.bold, color: PikaColors.primary),
            decoration: InputDecoration(
              hintText: trip.city != null ? "${trip.city!.city}, ${trip.city!.country}" : "Search City (5 limits)...",
              prefixIcon: const Icon(Icons.location_searching, color: PikaColors.primary),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputCards() {
    return Row(
      children: [
        Expanded(
          child: GlassCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("BUDGET", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: PikaColors.textDim)),
                TextField(
                  controller: _budgetController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: PikaColors.primary),
                  decoration: const InputDecoration(border: InputBorder.none, prefixText: "\$"),
                  onChanged: (v) => ref.read(tripProvider.notifier).updateBudget(double.tryParse(v) ?? 0),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: GlassCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("DAYS", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: PikaColors.textDim)),
                TextField(
                  controller: _daysController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: PikaColors.primary),
                  decoration: const InputDecoration(border: InputBorder.none, suffixText: "d"),
                  onChanged: (v) => ref.read(tripProvider.notifier).updateDays(int.tryParse(v) ?? 0),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStyleSelector(TripState trip) {
    return Row(
      children: ['budget', 'standard', 'luxury'].map((style) {
        bool isSelected = trip.style == style;
        return Expanded(
          child: GestureDetector(
            onTap: () => ref.read(tripProvider.notifier).updateStyle(style),
            child: Container(
              margin: const EdgeInsets.all(4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? PikaColors.primary : PikaColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  style.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : PikaColors.primary,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionButtons(TripState trip) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: trip.city == null ? null : () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: PikaColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: const Text("INITIALIZE PLAN", style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
      ),
    ).animate().scale(delay: 400.ms);
  }
}
