import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/pika_colors.dart';
import '../../providers/trip_provider.dart';
import '../../providers/user_provider.dart';
import '../widgets/glass_card.dart';
import 'trip_planner_screen.dart';
import 'analytics_screen.dart';
import 'budget_simulator_screen.dart';
import 'expense_tracker_screen.dart';

class HomeDashboard extends ConsumerWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider);

    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSurvivalHeader(trip),
                  const SizedBox(height: 30),
                  _buildStrategicGrid(context),
                  const SizedBox(height: 40),
                  _buildSectionLabel("Intelligence Feed"),
                  const SizedBox(height: 15),
                  _buildIntelligenceFeed(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 100,
      backgroundColor: PikaColors.lightOrange,
      elevation: 0,
      floating: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Image.asset('assets/images/logo/pika_branding_name.png', height: 22, color: PikaColors.primary),
        centerTitle: true,
      ),
      actions: [
        Consumer(
          builder: (context, ref, _) {
            final user = ref.watch(userProvider);
            return Row(
              children: [
                if (user.isPro) 
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(8)),
                    child: const Text("PRO", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: GestureDetector(
                    onTap: () => ref.read(userProvider.notifier).togglePro(),
                    child: CircleAvatar(
                      backgroundColor: PikaColors.primary.withOpacity(0.05),
                      child: const Icon(Icons.person_outline, color: PikaColors.primary),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildSurvivalHeader(TripState trip) {
    Color scoreColor = trip.survivalScore > 70 ? PikaColors.primary : (trip.survivalScore > 40 ? PikaColors.warning : PikaColors.danger);
    
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          _buildScoreRing(trip.survivalScore, scoreColor),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip.city != null ? trip.city!.city.toUpperCase() : "TARGET UNKNOWN",
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 2, color: PikaColors.textDim),
                ),
                Text(
                  "${trip.survivalScore.toInt()}% SURVIVAL",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: scoreColor),
                ),
                const SizedBox(height: 4),
                Text(
                  trip.survivalScore > 70 ? "Tactical Advantage" : "Economic Pressure",
                  style: TextStyle(fontSize: 12, color: scoreColor.withOpacity(0.6), fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1, end: 0);
  }

  Widget _buildScoreRing(double score, Color color) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 70,
          height: 70,
          child: CircularProgressIndicator(
            value: score / 100,
            strokeWidth: 8,
            backgroundColor: PikaColors.primary.withOpacity(0.05),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
        Icon(Icons.shield, color: color, size: 24),
      ],
    );
  }

  Widget _buildStrategicGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.1,
      children: [
        _buildActionCard(context, "PLANNER", Icons.map_outlined, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const TripPlannerScreen()));
        }),
        _buildActionCard(context, "ANALYTICS", Icons.insights_outlined, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AnalyticsScreen()));
        }),
        _buildActionCard(context, "SIMULATOR", Icons.model_training_outlined, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const BudgetSimulatorScreen()));
        }),
        _buildActionCard(context, "TRACKER", Icons.history_edu_outlined, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ExpenseTrackerScreen()));
        }),
      ],
    );
  }

  Widget _buildActionCard(BuildContext context, String label, IconData icon, VoidCallback onTap) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: PikaColors.primary.withOpacity(0.05), shape: BoxShape.circle),
              child: Icon(icon, color: PikaColors.primary, size: 28),
            ),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1, color: PikaColors.textMain)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5, color: PikaColors.textDim),
    );
  }

  Widget _buildIntelligenceFeed() {
    return Column(
      children: [
        _buildFeedItem("Market Intelligence: Tokyo indices stabilized.", Icons.verified_user_outlined, PikaColors.primary),
        _buildFeedItem("Budget Alert: Food costs rising in Paris.", Icons.error_outline, PikaColors.warning),
        _buildFeedItem("Session Ready: GGUF Model initialized.", Icons.offline_bolt_outlined, PikaColors.primary),
      ],
    );
  }

  Widget _buildFeedItem(String text, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 15),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: PikaColors.textMain))),
          ],
        ),
      ),
    );
  }
}
