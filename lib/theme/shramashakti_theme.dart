import 'package:flutter/material.dart';

abstract final class ShramashaktiColors {
  static const aqua = Color(0xFF20CFC3);
  static const teal = Color(0xFF073B3A);
  static const softAqua = Color(0xFFDDF8F4);
  static const white = Color(0xFFFFFFFF);
  static const deep = Color(0xFF062B2B);
  static const muted = Color(0xFF9ABDB9);
}

ThemeData buildShramashaktiTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: ShramashaktiColors.aqua,
    brightness: Brightness.dark,
    primary: ShramashaktiColors.aqua,
    surface: ShramashaktiColors.teal,
  );
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ShramashaktiColors.deep,
    colorScheme: scheme,
    fontFamily: 'Roboto',
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ShramashaktiColors.white.withValues(alpha: .06),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
      labelStyle: const TextStyle(color: ShramashaktiColors.muted),
      hintStyle: const TextStyle(color: ShramashaktiColors.muted),
      prefixIconColor: ShramashaktiColors.aqua,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: ShramashaktiColors.white.withValues(alpha: .12),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: ShramashaktiColors.white.withValues(alpha: .12),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: ShramashaktiColors.aqua,
          width: 1.5,
        ),
      ),
    ),
  );
}
