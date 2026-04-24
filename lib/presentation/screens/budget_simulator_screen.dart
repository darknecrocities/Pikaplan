import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/pika_colors.dart';
import '../../providers/trip_provider.dart';
import '../../engine/calculators.dart';
import '../widgets/glass_card.dart';

class BudgetSimulatorScreen extends ConsumerStatefulWidget {
  const BudgetSimulatorScreen({super.key});

  @override
  ConsumerState<BudgetSimulatorScreen> createState() => _BudgetSimulatorScreenState();
}

class _BudgetSimulatorScreenState extends ConsumerState<BudgetSimulatorScreen> {
  double _simBudget = 1000;
  int _simDays = 7;

  @override
  void initState() {
    super.initState();
    final trip = ref.read(tripProvider);
    _simBudget = trip.budget;
    _simDays = trip.days;
  }

  double _calculateSimScore(TripState trip) {
    if (trip.city == null) return 0;
    return BudgetCalculator.calculateSurvivalScore(
      _simBudget,
      _simDays,
      trip.city!,
      trip.style,
    );
  }

  @override
  Widget build(BuildContext context) {
    final trip = ref.watch(tripProvider);
    final simScore = _calculateSimScore(trip);

    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      appBar: AppBar(
        title: const Text('Budget Simulator'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildScoreDisplay(simScore),
            const SizedBox(height: 30),
            _buildControlBar("Budget", _simBudget, 100, 20000, (v) => setState(() => _simBudget = v), prefix: "\$"),
            const SizedBox(height: 20),
            _buildControlBar("Trip Days", _simDays.toDouble(), 1, 90, (v) => setState(() => _simDays = v.toInt())),
            const SizedBox(height: 30),
            _buildComparisonCard(trip, simScore),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreDisplay(double score) {
    Color scoreColor = score > 70 ? PikaColors.primary : (score > 40 ? PikaColors.warning : PikaColors.danger);
    return GlassCard(
      child: Column(
        children: [
          const Text("Projected Survival Score", style: TextStyle(color: PikaColors.textDim)),
          const SizedBox(height: 10),
          Text(
            score.toInt().toString(),
            style: TextStyle(fontSize: 72, fontWeight: FontWeight.w900, color: scoreColor),
          ),
          Text(
            score > 70 ? "SAFE" : (score > 40 ? "WARNING" : "CRITICAL"),
            style: TextStyle(fontWeight: FontWeight.bold, color: scoreColor, letterSpacing: 2),
          ),
        ],
      ),
    );
  }

  Widget _buildControlBar(String label, double val, double min, double max, Function(double) onChanged, {String prefix = ""}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("$prefix${val.toInt()}", style: const TextStyle(color: PikaColors.primary, fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: val,
          min: min,
          max: max,
          activeColor: PikaColors.primary,
          inactiveColor: PikaColors.primary.withOpacity(0.1),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildComparisonCard(TripState trip, double newScore) {
    double diff = newScore - trip.survivalScore;
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Icon(
            diff >= 0 ? Icons.trending_up : Icons.trending_down,
            color: diff >= 0 ? PikaColors.primary : PikaColors.danger,
            size: 40,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  diff >= 0 ? "Potential Improvement" : "Budget Pressure Increase",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "Adjusting settings ${diff >= 0 ? 'improves' : 'reduces'} survival by ${diff.abs().toInt()} points.",
                  style: const TextStyle(color: PikaColors.textDim, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
