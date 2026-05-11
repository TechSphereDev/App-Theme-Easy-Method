import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  // This getter is what your Switch uses
  bool get isDark => _themeMode == ThemeMode.dark;

  // This function takes the bool from Switch
  void toggleTheme() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners(); // Ring the bell so MaterialApp rebuilds
  }
}
