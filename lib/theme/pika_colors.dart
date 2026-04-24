import 'package:flutter/material.dart';

class PikaColors {
  // Primary Palette
  static const Color primary = Color(0xFF0A3D2E); // Deep Forest Green
  static const Color secondary = Color(0xFFF9E8D0); // Sand/Gold
  static const Color accent = Color(0xFF1B4D3E); // Lighter Forest
  
  // Backgrounds
  static const Color lightOrange = Color(0xFFFCF6E7); // Warm Cream / Light Orange
  static const Color white = Colors.white;
  
  // Text Colors
  static const Color textMain = Color(0xFF0A3D2E); // Consistent with primary
  static const Color textDim = Color(0x990A3D2E);
  
  // Status Colors
  static const Color danger = Color(0xFFB33A3A);
  static const Color warning = Color(0xFFE6A23C);
  static const Color safe = Color(0xFF0A3D2E);
  
  // Gradients
  static const LinearGradient premiumGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
