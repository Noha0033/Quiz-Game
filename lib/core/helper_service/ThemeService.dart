import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService extends ChangeNotifier {
  final _box = GetStorage();
  final _key = 'isDarkMode';

  bool get isDark => _box.read(_key) ?? false;

  ThemeMode get themeMode =>
      isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _box.write(_key, !isDark);
    notifyListeners(); // 🔥 أهم سطر
  }
}
