import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/pika_colors.dart';
import '../../providers/trip_provider.dart';
import '../widgets/glass_card.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider);

    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      appBar: AppBar(
        title: const Text('Intelligence Analytics'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildChartSection(trip),
            const SizedBox(height: 30),
            _buildMetricsGrid(trip),
            const SizedBox(height: 30),
            _buildRiskReport(trip),
          ],
        ),
      ),
    );
  }

  Widget _buildChartSection(TripState trip) {
    return GlassCard(
      height: 250,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("BURN RATE ESTIMATION", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1, color: PikaColors.textDim)),
          const SizedBox(height: 20),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 3.5), FlSpot(3, 5), FlSpot(4, 4)],
                    isCurved: true,
                    color: PikaColors.primary,
                    barWidth: 4,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(show: true, color: PikaColors.primary.withOpacity(0.1)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid(TripState trip) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildMetricCard("AFFORDABILITY", trip.survivalScore >= 70 ? "HIGH" : "COMPLEX", PikaColors.primary),
        _buildMetricCard("MARKET DENSITY", "MODERATE", Colors.blue),
        _buildMetricCard("INFLATION RISK", "LOW", PikaColors.primary),
        _buildMetricCard("CURRENCY DELTA", "STABLE", Colors.indigo),
      ],
    );
  }

  Widget _buildMetricCard(String label, String value, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: PikaColors.textDim)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: color)),
        ],
      ),
    );
  }

  Widget _buildRiskReport(TripState trip) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      color: PikaColors.primary.withOpacity(0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.security, color: PikaColors.primary),
              const SizedBox(width: 10),
              const Text("TACTICAL RISK REPORT", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: PikaColors.primary)),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            "Current mission profile indicates a sustainable market entry. No significant capital threats detected beyond standard lifestyle indices.",
            style: TextStyle(fontSize: 14, color: PikaColors.textMain, height: 1.5),
          ),
        ],
      ),
    );
  }
}
