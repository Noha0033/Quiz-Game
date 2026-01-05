import 'package:flutter/material.dart';

class AppThemes {
  // ثيم فاتح
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: Colors.black),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red, // اللون الافتراضي للأزرار
        foregroundColor: Colors.white,
      ),
    ),
  );

  // ثيم داكن
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: const AppBarTheme(backgroundColor: Colors.black, foregroundColor: Colors.white),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue[900], // اللون الجديد للأزرار في الوضع الليلي
        foregroundColor: Colors.white,
      ),
    ),
  );
}
