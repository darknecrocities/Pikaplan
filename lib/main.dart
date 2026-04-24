import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/main_layout.dart';
import 'theme/pika_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: PikaPlanApp()));
}

class PikaPlanApp extends StatelessWidget {
  const PikaPlanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PikaPlan AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: PikaColors.primary,
        scaffoldBackgroundColor: PikaColors.lightOrange,
        colorScheme: ColorScheme.fromSeed(
          seedColor: PikaColors.primary,
          primary: PikaColors.primary,
          secondary: PikaColors.secondary,
          surface: PikaColors.lightOrange,
        ),
        textTheme: GoogleFonts.outfitTextTheme(),
      ),
      home: const SplashScreen(),
    );
  }
}
