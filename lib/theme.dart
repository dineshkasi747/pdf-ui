import 'package:flutter/material.dart';

class AppTheme {
  // Primary colors matching the reference design
  static const Color primaryPurple = Color(0xFF8A72F6);
  static const Color lightPurpleBg = Color(0xFFF5F1FF);
  static const Color accentOrange = Color(0xFFFF9E2C);
  static const Color lightOrange = Color(0xFFFFECE0);
  
  static const Color textDark = Color(0xFF2C2643);
  static const Color textMedium = Color(0xFF6B6580);
  static const Color textLight = Color(0xFF9E99B3);
  
  static const Color cardBorder = Color(0xFFE8E3FF);
  
  // Gradients
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFBF9FF),
      Color(0xFFEDE5FF),
    ],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF9F8BFF),
      Color(0xFF755CE6),
    ],
  );

  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFB74D),
      Color(0xFFFF9800),
    ],
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryPurple,
        primary: primaryPurple,
        secondary: accentOrange,
        surface: Colors.transparent,
      ),
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: textDark,
          fontWeight: FontWeight.bold,
          fontSize: 32.0,
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(
          color: textDark,
          fontWeight: FontWeight.bold,
          fontSize: 24.0,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          color: textDark,
          fontWeight: FontWeight.w800,
          fontSize: 20.0,
        ),
        titleMedium: TextStyle(
          color: textDark,
          fontWeight: FontWeight.bold,
          fontSize: 16.0,
        ),
        bodyLarge: TextStyle(
          color: textMedium,
          fontSize: 16.0,
        ),
        bodyMedium: TextStyle(
          color: textMedium,
          fontSize: 14.0,
        ),
        labelLarge: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16.0,
        ),
      ),
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
          side: const BorderSide(color: cardBorder, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: primaryPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

// Utility styling extensions to make code cleaner
extension CustomStyles on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  
  BoxDecoration get glassDecoration => BoxDecoration(
    color: Colors.white.withOpacity(0.85),
    borderRadius: BorderRadius.circular(28),
    border: Border.all(color: AppTheme.cardBorder, width: 1.5),
    boxShadow: [
      BoxShadow(
        color: AppTheme.primaryPurple.withOpacity(0.08),
        blurRadius: 16,
        offset: const Offset(0, 8),
      ),
    ],
  );
}
