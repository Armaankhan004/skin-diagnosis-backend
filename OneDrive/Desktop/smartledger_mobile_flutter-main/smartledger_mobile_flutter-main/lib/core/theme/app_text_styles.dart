import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Centralized font family source
  static TextStyle get _baseStyle => GoogleFonts.poppins();
  static String? get fontFamily => _baseStyle.fontFamily;

  // Headings
  static TextStyle h1 = _baseStyle.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w700, // Bold
    color: Colors.white,
  );
  
  static TextStyle h2 = _baseStyle.copyWith(
    fontSize: 28,
    fontWeight: FontWeight.w700, // Bold
    color: Colors.white,
  );
  
  static TextStyle h3 = _baseStyle.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w600, // SemiBold
    color: Colors.white,
  );

  static TextStyle h4 = _baseStyle.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w600, // SemiBold
    color: Colors.white,
  );
  
  // Body text
  static TextStyle bodyLarge = _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400, // Regular
    color: AppColors.textPrimary,
  );
  
  static TextStyle bodyMedium = _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400, // Regular
    color: AppColors.textSecondary,
  );
  
  static TextStyle bodySmall = _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400, // Regular
    color: AppColors.textTertiary,
  );
  
  // Button text
  static TextStyle button = _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600, // SemiBold
    color: Colors.white,
  );
  
  // Label text
  static TextStyle label = _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.textPrimary,
  );
  
  static TextStyle labelSmall = _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.textSecondary,
  );
}
