import 'package:flutter/material.dart';

class AppTheme {
  // Colors - Police theme with navy blue and gold
  static const Color primaryNavy = Color(0xFF1A237E);
  static const Color darkNavy = Color(0xFF0D1442);
  static const Color accentGold = Color(0xFFFFB300);
  static const Color accentBlue = Color(0xFF42A5F5);
  static const Color surfaceDark = Color(0xFF1E1E2E);
  static const Color surfaceCard = Color(0xFF252540);
  static const Color surfaceLight = Color(0xFF2D2D4A);
  static const Color textPrimary = Color(0xFFE8E8F0);
  static const Color textSecondary = Color(0xFF9E9EB8);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color danger = Color(0xFFEF5350);
  static const Color info = Color(0xFF29B6F6);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryNavy,
      scaffoldBackgroundColor: surfaceDark,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.dark(
        primary: primaryNavy,
        secondary: accentGold,
        surface: surfaceCard,
        error: danger,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkNavy,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryNavy,
          foregroundColor: Colors.white,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: textSecondary.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: accentGold, width: 2),
        ),
        labelStyle: const TextStyle(color: textSecondary),
        hintStyle: TextStyle(color: textSecondary.withValues(alpha: 0.5)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: darkNavy,
        selectedItemColor: accentGold,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: accentGold,
        foregroundColor: Colors.black,
      ),
    );
  }

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryNavy, Color(0xFF283593)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFB300), Color(0xFFFF8F00)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [surfaceCard, surfaceLight],
  );

  // Status colors
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'dalam penyelidikan':
        return info;
      case 'dalam penyidikan':
        return warning;
      case 'selesai':
        return success;
      case 'ditutup':
        return danger;
      case 'dapat diproses':
        return success;
      case 'tidak dapat diproses':
        return danger;
      default:
        return textSecondary;
    }
  }

  // Status icon
  static IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'dalam penyelidikan':
        return Icons.search;
      case 'dalam penyidikan':
        return Icons.gavel;
      case 'selesai':
        return Icons.check_circle;
      case 'ditutup':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }
}
