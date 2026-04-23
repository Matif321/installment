import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryGreen = Color(0xFF0F9D58);
  static const Color secondaryGreen = Color(0xFF34A853);
  
  static const Color background = Color(0xFFF8F9FB); 
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF1E1E1E);
  static const Color textSecondary = Color(0xFF757575);
  
  static const LinearGradient headerGradient = LinearGradient(
    colors: [primaryGreen, secondaryGreen],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient blueGradient = LinearGradient(
    colors: [Color(0xFF4A90E2), Color(0xFF5CA3EE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF27AE60), Color(0xFF2ECC71)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFF2994A), Color(0xFFF2C94C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
