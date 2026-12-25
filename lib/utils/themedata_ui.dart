import 'package:flutter/material.dart';

abstract class AppTheme {
  ThemeData get theme;
}

class AppLightTheme implements AppTheme {
  AppLightTheme._();
  static final AppLightTheme instance = AppLightTheme._();

  @override
  late final ThemeData theme = ThemeData(
    
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.light,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      backgroundColor: Colors.transparent,
      actionsIconTheme: IconThemeData(
        color: Colors.black,
        size: 24
      ),
    ),
    scaffoldBackgroundColor: Colors.white,
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}