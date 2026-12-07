import 'package:flutter/material.dart';

/// Палитра «Рядом»: спокойные цвета, крупные элементы, высокий контраст.
class RyadomColors {
  static const ink = Color(0xFF17323B);
  static const teal = Color(0xFF1F6F78);
  static const coral = Color(0xFFC4623F);
  static const muted = Color(0xFF6B7B80);
  static const line = Color(0xFFDFE6E5);
  static const mint = Color(0xFFEAF2F1);
  static const peach = Color(0xFFF6E7E0);
  static const sand = Color(0xFFF7F5F0);
  static const green = Color(0xFF2E7D5B);
  static const white = Colors.white;
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: RyadomColors.teal,
      primary: RyadomColors.teal,
      secondary: RyadomColors.coral,
      surface: RyadomColors.sand,
    ),
    scaffoldBackgroundColor: RyadomColors.sand,
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: RyadomColors.ink,
      displayColor: RyadomColors.ink,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: RyadomColors.sand,
      foregroundColor: RyadomColors.ink,
      elevation: 0,
      centerTitle: false,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: RyadomColors.teal,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(58),
        textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: RyadomColors.muted,
        minimumSize: const Size.fromHeight(48),
        side: const BorderSide(color: RyadomColors.line, width: 1.5),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    cardTheme: CardThemeData(
      color: RyadomColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: RyadomColors.line),
      ),
      margin: EdgeInsets.zero,
    ),
  );
}

/// Заголовок в духе Georgia: на Android используем системный serif.
const serifStyle = TextStyle(
  fontFamily: 'serif',
  fontWeight: FontWeight.w700,
  letterSpacing: -0.4,
  color: RyadomColors.ink,
);
