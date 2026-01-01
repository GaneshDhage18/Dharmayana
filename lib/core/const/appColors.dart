import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color.fromARGB(255, 52, 143, 105); // lighter
  static const Color primaryDark = Color.fromARGB(255, 28, 80, 61); // darker

  static const Color bg = Color(0xFFF7F7F7);
  static const Color muted = Color(0xFF7A8C84);
  static const Color dot = Color(0xFFD0D8D4);
  static const Color card = Color(0xFF6A8F80);
  static const Color placeholder = Color(0xFFE0E0E0);
  static const Color orange = Color(0xFFFF9800);

  /// Top → Dark, Bottom → Faded
  static const LinearGradient primaryVerticalGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryDark, primary],
  );
}
