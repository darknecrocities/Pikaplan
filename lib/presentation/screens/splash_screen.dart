import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/pika_colors.dart';
import '../../data/data_ingestion_service.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    // Ignite Offline Database
    await DataIngestionService.ingestDatasets();
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Minimalist Brand Identity
            Text(
              'PIKAPLAN',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: PikaColors.primary,
                letterSpacing: 8,
              ),
            ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),

            const SizedBox(height: 10),
            
            Container(
              width: 40,
              height: 2,
              color: PikaColors.primary,
            ).animate().fadeIn(delay: 400.ms).scaleX(begin: 0, end: 1),

            const SizedBox(height: 20),

            Text(
              'OFFLINE INTELLIGENCE',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: PikaColors.textDim,
                letterSpacing: 2,
              ),
            ).animate().fadeIn(delay: 800.ms),
          ],
        ),
      ),
    );
  }
}
