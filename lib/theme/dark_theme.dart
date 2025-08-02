import 'package:flutter/material.dart';

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Color(0xFF00B4D8), // Teal
  scaffoldBackgroundColor: Color(0xFF0A192F), // Navy background
  fontFamily: 'Poppins',
  cardColor: Colors.white.withOpacity(0.1),
  colorScheme: ColorScheme.dark(
    primary: Color(0xFF00B4D8),
    secondary: Color(0xFFCAF0F8), // Light teal
    background: Color(0xFF0A192F),
    surface: Color(0xFF112240),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFF112240),
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  cardTheme: CardTheme(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),
    elevation: 8,
    shadowColor: Colors.black26,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF112240),
    selectedItemColor: Color(0xFF00B4D8),
    unselectedItemColor: Color(0xFFCAF0F8),
    showUnselectedLabels: true,
  ),
);
