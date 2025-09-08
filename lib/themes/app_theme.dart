import 'package:flutter/material.dart';

class AppTheme {
  static final seedColor = Colors.deepPurple;

  static ThemeData lightTheme = ThemeData(
    colorSchemeSeed: seedColor,
    brightness: Brightness.light,
    useMaterial3: true,
  );

  static ThemeData darkTheme = ThemeData(
    colorSchemeSeed: seedColor,
    brightness: Brightness.dark,
    useMaterial3: true,
  );
}
