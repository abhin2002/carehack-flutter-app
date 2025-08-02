import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Color(0xFF00B4D8), // Teal
  scaffoldBackgroundColor: Colors.white,
  fontFamily: 'Poppins',
  cardColor: Colors.white.withOpacity(0.8),
  colorScheme: ColorScheme.light(
    primary: Color(0xFF00B4D8),
    secondary: Color(0xFF023E8A), // Navy
    background: Colors.white,
    surface: Colors.white,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFF00B4D8),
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
    shadowColor: Colors.black12,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedItemColor: Color(0xFF00B4D8),
    unselectedItemColor: Color(0xFF023E8A),
    showUnselectedLabels: true,
  ),
);
