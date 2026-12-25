import 'package:flutter/material.dart';

abstract final class Palette {
  static const paper = Color(0xFFF8F6EF);
  static const white = Color(0xFFFFFEFA);
  static const ink = Color(0xFF192D24);
  static const forest = Color(0xFF183B2D);
  static const muted = Color(0xFF52645A);
  static const line = Color(0xFFE0E5D9);
  static const lime = Color(0xFFE0EEA5);
}

final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Palette.forest,
    primary: Palette.forest,
    surface: Palette.white,
  ),
  scaffoldBackgroundColor: Palette.paper,
  appBarTheme: const AppBarTheme(
    backgroundColor: Palette.paper,
    foregroundColor: Palette.ink,
    surfaceTintColor: Colors.transparent,
    centerTitle: false,
  ),
  chipTheme: const ChipThemeData(
    backgroundColor: Palette.white,
    selectedColor: Palette.lime,
    side: BorderSide(color: Palette.line),
    labelStyle: TextStyle(color: Palette.ink, fontWeight: FontWeight.w600),
    shape: StadiumBorder(),
  ),
);
