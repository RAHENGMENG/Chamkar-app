import 'package:flutter/material.dart';

class AppThemes {
  // Light Theme
  static final light = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFFFF6E40), // Orange
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black),
    ),
  );

  // Dark Theme
  static final dark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFFFF6E40), // Orange
    scaffoldBackgroundColor: const Color(0xFF121212),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF121212),
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
    ),
  );
}