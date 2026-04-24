import 'package:flutter/material.dart';

class AppTheme {
  static const _green = Color(0xFF1B5E20);
  static const _lightGreen = Color(0xFF388E3C);
  static const _accent = Color(0xFF76FF03);
  static const _surface = Color(0xFF1A1A2E);
  static const _card = Color(0xFF16213E);

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: _lightGreen,
          secondary: _accent,
          surface: _surface,
          onSurface: Colors.white,
        ),
        scaffoldBackgroundColor: _surface,
        cardTheme: CardThemeData(
          color: _card,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _green,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: _card,
          selectedColor: _lightGreen,
          labelStyle: const TextStyle(color: Colors.white, fontSize: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        tabBarTheme: const TabBarThemeData(
          labelColor: _accent,
          unselectedLabelColor: Colors.white54,
          indicatorColor: _accent,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: _card,
          selectedItemColor: _accent,
          unselectedItemColor: Colors.white38,
        ),
      );

  static const liveColor = Color(0xFFE53935);
  static const ftColor = Color(0xFF78909C);
  static const nsColor = Color(0xFF42A5F5);
}
