import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/pika_colors.dart';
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
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PikaColors.lightOrange, // Requested Light Orange Background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Floating Brand Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: PikaColors.primary.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                'assets/images/logo/pika_app_logo_noBG.png',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
              ),
            )
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .moveY(begin: -10, end: 10, duration: 2.seconds, curve: Curves.easeInOut)
            .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05)),

            const SizedBox(height: 30),

            // Strategic Name
            const Text(
              'PIKAPLAN AI',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: PikaColors.primary,
                letterSpacing: 4,
              ),
            ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0),

            const SizedBox(height: 10),

            // Intelligence Tagline
            Text(
              'OFFLINE BRAIN • TRAVEL BATTLE READY',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: PikaColors.primary.withOpacity(0.4),
                letterSpacing: 2,
              ),
            ).animate().fadeIn(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}
