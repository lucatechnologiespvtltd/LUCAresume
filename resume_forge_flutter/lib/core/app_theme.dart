import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(useMaterial3: true);
  static ThemeData get darkTheme => ThemeData(useMaterial3: true, brightness: Brightness.dark);
}
