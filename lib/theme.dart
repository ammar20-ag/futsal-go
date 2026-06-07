import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF00C853);
  static const primaryDark = Color(0xFF00952E);
  static const primaryLight = Color(0xFFE8FFF0);
  static const dark = Color(0xFF0A0F0D);
  static const darkCard = Color(0xFF131A15);
  static const surface = Color(0xFF1C2620);
  static const surfaceLight = Color(0xFF243029);
  static const textPrimary = Color(0xFFF0FFF4);
  static const textSecondary = Color(0xFF8FA896);
  static const accent = Color(0xFFFFD600);
  static const danger = Color(0xFFFF5252);
  static const warning = Color(0xFFFFAB40);
}

ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      surface: AppColors.darkCard,
    ),
    textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.dark,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.textPrimary),
    ),
  );
}

String formatRupiah(int amount) {
  if (amount >= 1000000) {
    double val = amount / 1000000;
    return 'Rp ${val % 1 == 0 ? val.toInt() : val.toStringAsFixed(1)}jt';
  }
  return 'Rp ${(amount / 1000).toStringAsFixed(0)}rb';
}
