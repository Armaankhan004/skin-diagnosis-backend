import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color darkBlue = Color(0xFF19275F);
  static const Color orange = Color(0xFFFD752D);
  static const Color red = Color(0xFFFD2D2D);
  
  // Neutral / Typography Colors
  static const Color black = Color(0xFF000000);
  static const Color darkGrey = Color(0xFF444444);
  static const Color grey = Color(0xFF9B9B9B);
  
  // Background colors
  static const Color white = Colors.white;
  static const Color lightGrey = Color(0xFFF9FAFB);
  static const Color inputFillColor = Color(0xFFF9FAFB);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color backgroundDark = darkBlue; // Alias

  // Border colors
  static const Color inputBorderColor = Color(0xFFE0E0E0);
  static const Color borderDark = Colors.white24; // Alias

  // Aliases
  static const Color primary = orange;
  
  // Status colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color errorRed = Color(0xFFFD2D2D); // Matching primary red
  static const Color warningOrange = Color(0xFFFD752D); // Matching primary orange
  
  // Text colors - Semantic aliases
  static const Color textPrimary = white;
  static const Color textSecondary = grey;
  static const Color textTertiary = darkGrey; // Or maybe keep grey? darkGrey is 444444, on black it's invisible. Let's make tertiary grey too or slightly darker white.
  // Actually, let's just swap primary and light?
  static const Color textLight = black; // For text on white buttons if any
}
