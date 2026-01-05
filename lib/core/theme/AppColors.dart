import 'package:flutter/material.dart';

class AppColors {
  static const colors_red = Color(0xFFE53935);
  static const colors_orange = Color(0xFFF6830F);
  static const colors_yellow = Color(0xFFFDB000);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color primaryText_black = Colors.black;
  static const Color primaryText_white = Colors.white;
  static const Color Container_Color = Color(0xFFFFECB3);
  static const Color Container_Color2 = Color(0xFFEF9A9A);
  static const Color Container_Color_dark = Colors.grey;
  static const Color accentOrange1 = Color(0xFFFF8A00);
  static const Color shadow = Color(0x33000000);
  static const Color primaryPurple = Color(0xFF6A11CB);
  // static const Color accentOrange = Color(0xFFFF8A00);
  static const Color secondaryBlue = Color(0xFF2575FC);
  static const Color successGreen = Color(0xFF00B09B);
  static const Color warningAmber = Color(0xFFFFB300);
  static const Color errorRed = Color(0xFFE53935);
  static const Color neutralGray = Color(0xFF757575);
  // static const Color lightBackground = Color(0xFFF5F5F5);
  // static const Color darkBackground = Color(0xFF121212);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1E1E1E);



  static const primary = Color(0xFFFAFAFA);
  static const accentOrange = Color(0xFFFF8A00);
  static const accentRed = Color(0xFFE53935);
  static const brightYellow = Color(0xFFFFC107);
  static const darkText = Color(0xFF222222);
  static const darktheme = Color(0xFF111827);


  // DARK
  static const Color darkBackground = Color(0xFF111827);
  static const Color darkSurface = Color(0xFF1F2937);
  static const Color darkButton = Color(0xFF0B1220);

  // اللون الأزرق الغامق المستخدم كبديل للـ أحمر/برتقالي/أصفر في الوضع الليلي
  static const Color darkBlue = Color(0xFF0D47A1);

  // LIGHT (بسيط)
  static const Color lightBackground = Colors.white;
  static const Color lightSurface = Color(0xFFF3F4F6);
  static const Color lightButton = Colors.black;
}

class AppTheme {
  // 🌙 DARK THEME
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
    ),
    cardColor: AppColors.darkSurface,
    // اجعل أزرار Elevated في الوضع الليلي باللون الأزرق الغامق
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );

  // ☀️ LIGHT THEME
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(color: Colors.black, fontSize: 20),
    ),
    // أضفت إعداد أساسي لأزرار Elevated في الفاتح (تبقى ألوانك الأصلية إذا أردت)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.colors_red,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}