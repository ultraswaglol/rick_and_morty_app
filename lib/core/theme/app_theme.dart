import 'package:flutter/material.dart';

class AppTheme {
  static const Color _darkBackground = Color(0xFF24282F);
  static const Color _darkText = Colors.white;
  static const Color _darkSecondaryText = Colors.white70;

  static const Color _lightBackground = Color(0xFFFFFFFF);
  static const Color _lightText = Color(0xFF24282F);
  static const Color _lightSecondaryText = Color(0xFF555555);

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: _darkBackground,
    primaryColor: _darkBackground,
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: _darkBackground,
      elevation: 0,
      titleTextStyle: TextStyle(
          color: _darkText, fontSize: 20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: _darkText),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _darkText),
      bodyMedium: TextStyle(color: _darkSecondaryText),
    ),
    iconTheme: const IconThemeData(color: _darkText),
    colorScheme: const ColorScheme.dark(
      surface: _darkBackground,
      secondary: Colors.orange,
    ),
  );

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: _lightBackground,
    primaryColor: _lightBackground,
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: _lightBackground,
      elevation: 0,
      titleTextStyle: TextStyle(
          color: _lightText, fontSize: 20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: _lightText),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _lightText),
      bodyMedium: TextStyle(color: _lightSecondaryText),
    ),
    iconTheme: const IconThemeData(color: _lightText),
    colorScheme: const ColorScheme.light(
      surface: _lightBackground,
      secondary: Colors.orange,
    ),
  );
}
