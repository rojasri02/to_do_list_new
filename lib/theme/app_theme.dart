
import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme Colors
  static const Color lime = Color(0xFFC5E86C);
  static const Color yellow = Color(0xFFFFDF78);
  static const Color cream = Color(0xFFFFF9E9);
  static const Color green = Color(0xFF8DBB55);
  static const Color brown = Color(0xFF51452F);
  static const Color peach = Color(0xFFFFC9A8);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF211D2B);
  static const Color darkSurface = Color(0xFF302A3D);
  static const Color darkCard = Color(0xFF393148);
  static const Color darkPurple = Color(0xFFC9B5F5);
  static const Color darkAccent = Color(0xFFA98BE8);
  static const Color darkText = Color(0xFFF5EDFF);
  static const Color darkSecondaryText = Color(0xFFC7BBD8);

  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,

      colorScheme: ColorScheme.fromSeed(
        seedColor: lime,
        brightness: Brightness.light,
        primary: green,
        secondary: yellow,
        surface: Colors.white,
        onSurface: brown,
      ),

      fontFamily: 'Roboto',

      appBarTheme: const AppBarTheme(
        backgroundColor: cream,
        foregroundColor: brown,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 4,
        shadowColor: brown.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),

      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: brown),
        bodyMedium: TextStyle(color: brown),
        titleLarge: TextStyle(
          color: brown,
          fontWeight: FontWeight.bold,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: TextStyle(
          color: brown.withValues(alpha: 0.55),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? Colors.white
              : Colors.grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? green
              : Colors.grey.shade300;
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,

      colorScheme: const ColorScheme.dark(
        primary: darkPurple,
        secondary: darkAccent,
        surface: darkSurface,
        onSurface: darkText,
        onPrimary: darkBackground,
        onSecondary: darkBackground,
      ),

      fontFamily: 'Roboto',

      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        foregroundColor: darkText,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.25),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),

      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: darkText),
        bodyMedium: TextStyle(color: darkText),
        titleLarge: TextStyle(
          color: darkText,
          fontWeight: FontWeight.bold,
        ),
      ),

      iconTheme: const IconThemeData(
        color: darkPurple,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkCard,
        hintStyle: const TextStyle(
          color: darkSecondaryText,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? Colors.white
              : Colors.grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? darkAccent
              : darkSurface;
        }),
      ),

      dividerColor: darkSecondaryText.withValues(alpha: 0.2),
    );
  }
}
