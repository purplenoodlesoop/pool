import "package:flutter/material.dart";

/// One dark theme, built around the felt.
///
/// The app is a table with some text on it, so the palette is the table's:
/// cloth green, rail timber, chalk. There is no light mode — a lit screen in a
/// dark room is what a phone in a pocket is for.
const feltDeep = Color(0xFF0D1B14);
const feltRaised = Color(0xFF163021);
const chalk = Color(0xFFEDE7D6);
const chalkDim = Color(0xFF8FA396);
const railTimber = Color(0xFF5B3A22);
const cueTip = Color(0xFF4682B4);

final poolTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: feltDeep,
  colorScheme: const ColorScheme.dark(
    primary: cueTip,
    surface: feltDeep,
    onSurface: chalk,
    secondary: Color(0xFFF2C230),
  ),
  textTheme: const TextTheme(
    displaySmall: TextStyle(
      color: chalk,
      fontSize: 30,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    ),
    titleMedium: TextStyle(
      color: chalk,
      fontSize: 17,
      fontWeight: FontWeight.w600,
    ),
    bodyMedium: TextStyle(color: chalkDim, fontSize: 14, height: 1.45),
    labelLarge: TextStyle(
      color: chalk,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    labelSmall: TextStyle(
      color: chalkDim,
      fontSize: 11,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.9,
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: const Color(0xFF1E8449),
      foregroundColor: Colors.white,
      minimumSize: const Size.fromHeight(52),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF13291C),
    hintStyle: const TextStyle(color: Color(0xFF6B7F72)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
  ),
);
