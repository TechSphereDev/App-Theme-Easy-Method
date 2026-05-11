import 'package:fitness_splash/core/theme/app_color_scheme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightheme = ThemeData(
    //brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: AppColorScheme.light,
  );
  static ThemeData darktheme = ThemeData(
    colorScheme: AppColorScheme.dark,
    //brightness: Brightness.dark,
    
  );
}
