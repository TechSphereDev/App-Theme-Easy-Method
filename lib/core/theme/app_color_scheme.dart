import 'package:flutter/material.dart';

class AppColorScheme {
  static ColorScheme light = ColorScheme.light(
    primary: Colors.blueGrey,
    onPrimary: Color(0xffFFFFFF),
    secondary: Color(0xff737373),
    onSecondary: Colors.pink,
    tertiary: Color(0xffF9F8FD),
    onTertiary: Color(0xff1D1A23),
    background: Colors.pink,
    onBackground: Colors.white,
    surface: Colors.white,
    onSurface: Colors.white,
    error: Colors.red,
    onError: Colors.white,
  );
  static ColorScheme dark = ColorScheme.dark(
    primary: Colors.pink,
    onPrimary: Colors.white,
    secondary: Colors.green,
    onSecondary: Colors.white,
    tertiary: Colors.yellow,
    onTertiary: Colors.black,
    background: Colors.white,
    onBackground: Colors.black,
    surface: Colors.black,
    onSurface: Colors.black,
    error: Colors.red,
    onError: Colors.white,
  );
}
