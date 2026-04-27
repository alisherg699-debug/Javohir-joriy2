import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryOrange = Color(0xFFFF5C00);
  static const Color primaryBlue = Color(0xFF0057FF);
  static const Color secondaryBlue = Color(0xFF00A3FF);
  static const Color background = Color(0xFFF8F9FA);
  static const Color cardBackground = Colors.white;
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textLight = Color(0xFF8A8A8E);
  
  static const LinearGradient blueGradient = LinearGradient(
    colors: [primaryBlue, secondaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
