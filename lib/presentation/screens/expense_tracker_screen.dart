import 'package:flutter/material.dart';
import '../../theme/pika_colors.dart';
import '../widgets/glass_card.dart';

class ExpenseTrackerScreen extends StatefulWidget {
  const ExpenseTrackerScreen({super.key});

  @override
  State<ExpenseTrackerScreen> createState() => _ExpenseTrackerScreenState();
}

class _ExpenseTrackerScreenState extends State<ExpenseTrackerScreen> {
  final List<Map<String, dynamic>> _expenses = [
    {'title': 'Dinner in Shinjuku', 'amount': 45.0, 'category': 'Food', 'icon': Icons.restaurant},
    {'title': 'Metro Pass', 'amount': 12.0, 'category': 'Transport', 'icon': Icons.train},
    {'title': 'Museum Entry', 'amount': 25.0, 'category': 'Entertainment', 'icon': Icons.museum},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      appBar: AppBar(
        title: const Text('Capital Tracker'),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          _buildTotalHeader(),
          Expanded(child: _buildExpenseList()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: PikaColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("LOG EXPENSE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildTotalHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: GlassCard(
        color: PikaColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
        child: Column(
          children: [
            const Text("TOTAL DISBURSED", style: TextStyle(color: Colors.white60, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 10),
            const Text("\$82.00", style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900)),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)),
              child: const Text("Under Daily Budget", style: TextStyle(color: Colors.white70, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpenseList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: _expenses.length,
      itemBuilder: (context, index) {
        final exp = _expenses[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: GlassCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: PikaColors.primary.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
                  child: Icon(exp['icon'] as IconData, color: PikaColors.primary),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(exp['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, color: PikaColors.textMain)),
                      Text(exp['category'] as String, style: const TextStyle(fontSize: 12, color: PikaColors.textDim)),
                    ],
                  ),
                ),
                Text(
                  "-\$${(exp['amount'] as double).toStringAsFixed(2)}",
                  style: const TextStyle(fontWeight: FontWeight.w900, color: PikaColors.danger, fontSize: 16),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
