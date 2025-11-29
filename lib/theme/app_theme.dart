import 'package:flutter/material.dart';

class AppTheme {
  // Modern Indigo & Slate Palette
  
  // Primary Colors (Indigo)
  static const Color primaryLight = Color(0xFF6366F1); // Indigo 500
  static const Color primaryDark = Color(0xFF818CF8);  // Indigo 400
  
  // Background Colors (Cool Gray / Slate)
  static const Color lightBg = Color(0xFFF9FAFB);      // Cool Gray 50
  static const Color darkBg = Color(0xFF111827);       // Cool Gray 900
  
  // Surface/Card Colors
  static const Color cardLight = Colors.white;
  static const Color cardDark = Color(0xFF1F2937);     // Cool Gray 800
  
  // Text Colors
  static const Color textLightPrimary = Color(0xFF111827); // Cool Gray 900
  static const Color textLightSecondary = Color(0xFF4B5563); // Cool Gray 600
  
  static const Color textDarkPrimary = Color(0xFFF9FAFB);  // Cool Gray 50
  static const Color textDarkSecondary = Color(0xFF9CA3AF); // Cool Gray 400

  // ---------------- LIGHT THEME ----------------
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: primaryLight,
    scaffoldBackgroundColor: lightBg,
    
    colorScheme: const ColorScheme.light(
      primary: primaryLight,
      secondary: primaryLight,
      surface: cardLight,
      background: lightBg,
      onPrimary: Colors.white,
      onSurface: textLightPrimary,
      onBackground: textLightPrimary,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: textLightPrimary,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: textLightPrimary),
      titleTextStyle: TextStyle(
        color: textLightPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5, // Modern tight spacing
      ),
    ),

    cardTheme: CardThemeData(
      color: cardLight,
      elevation: 0, // Flat modern look
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryLight,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 16,
      ),
      labelStyle: const TextStyle(color: textLightSecondary),
      hintStyle: TextStyle(color: Colors.grey.shade400),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: primaryLight,
          width: 2,
        ),
      ),
    ),
    
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primaryLight,
      unselectedItemColor: textLightSecondary,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
    
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: textLightPrimary),
      bodyMedium: TextStyle(color: textLightSecondary),
      titleLarge: TextStyle(color: textLightPrimary, fontWeight: FontWeight.bold, letterSpacing: -0.5),
    ),
    
    iconTheme: const IconThemeData(color: textLightSecondary),
  );

  // ---------------- DARK THEME ----------------
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primaryDark,
    scaffoldBackgroundColor: darkBg,
    
    colorScheme: const ColorScheme.dark(
      primary: primaryDark,
      secondary: primaryDark,
      surface: cardDark,
      background: darkBg,
      onPrimary: Colors.white,
      onSurface: textDarkPrimary,
      onBackground: textDarkPrimary,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: darkBg,
      foregroundColor: textDarkPrimary,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: textDarkPrimary),
      titleTextStyle: TextStyle(
        color: textDarkPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      ),
    ),

    cardTheme: CardThemeData(
      color: cardDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFF374151), width: 1), // Cool Gray 700
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryDark,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1F2937), // Cool Gray 800
      contentPadding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 16,
      ),
      labelStyle: const TextStyle(color: textDarkSecondary),
      hintStyle: const TextStyle(color: Color(0xFF6B7280)), // Cool Gray 500
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF374151)), // Cool Gray 700
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF374151)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: primaryDark,
          width: 2,
        ),
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1F2937), // Cool Gray 800
      selectedItemColor: primaryDark,
      unselectedItemColor: Color(0xFF9CA3AF), // Cool Gray 400
      elevation: 8,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
    
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: textDarkPrimary),
      bodyMedium: TextStyle(color: textDarkSecondary),
      titleLarge: TextStyle(color: textDarkPrimary, fontWeight: FontWeight.bold, letterSpacing: -0.5),
    ),
    
    iconTheme: const IconThemeData(color: textDarkSecondary),
  );
}
