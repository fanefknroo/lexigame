import 'package:flutter/material.dart';

/// Theme configuration for Animal Avatar Creator
class AppTheme {
  static const Color primaryColor = Colors.teal;
  static const Color accentColor = Colors.tealAccent;
  static const Color backgroundColor = Colors.white;
  static const Color textColor = Colors.black87;

  static ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      primarySwatch: Colors.teal,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      buttonTheme: const ButtonThemeData(
        buttonColor: Colors.teal,
        textTheme: ButtonTextTheme.primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.grey.shade200,
        selectedColor: Colors.teal,
        disabledColor: Colors.grey,
        labelStyle: const TextStyle(color: Colors.black87),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        brightness: Brightness.light,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: Colors.teal,
        inactiveTrackColor: Colors.teal.withOpacity(0.2),
        thumbColor: Colors.teal,
        trackHeight: 4.0,
      ),
    );
  }
}

/// App configuration and constants
class AppConfig {
  static const String appName = 'Animal Avatar Creator';

  // Avatar constraints
  static const double minAvatarSize = 0.5;
  static const double maxAvatarSize = 1.5;
  static const double defaultAvatarSize = 1.0;

  // Avatar customization options count
  static const int animalTypesCount = 6;
  static const int hairStylesCount = 5;
  static const int eyeStylesCount = 4;
  static const int colorOptionsCount = 12;
}
