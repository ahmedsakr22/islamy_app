import 'package:flutter/material.dart';

class mytheme {
  static const Color colorBlack = Color.fromRGBO(36, 36, 36, 1.0);
  static const Color colorGold = Color.fromRGBO(183, 147, 95, 1.0);

  static ThemeData light_theme = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        titleTextStyle: TextStyle(
            fontSize: 30, fontWeight: FontWeight.bold, color: colorBlack)),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      // backgroundColor: colorGold,
      selectedItemColor: colorBlack,
      unselectedItemColor: Colors.white,
      selectedIconTheme: IconThemeData(
        color: colorBlack,
      ),
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
          color: colorBlack, fontSize: 18, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(color: colorBlack, fontSize: 14),
      // Add other text styles as needed
    ),
  );

  static ThemeData dark_theme = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        titleTextStyle: TextStyle(
            fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: Colors.white, fontSize: 16),
      bodyMedium: TextStyle(color: Colors.white, fontSize: 14),
      // Add other text styles as needed
    ),
  );
}
