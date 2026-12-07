import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NovaColors {
  static const primary = Color(0xFF174B5B);
  static const secondary = Color(0xFF329D9C);
  static const accent = Color(0xFFE8A23D);
  static const background = Color(0xFFF4F6F8);
  static const text = Color(0xFF263238);
  static const white = Color(0xFFFFFFFF);
}

const double kMaxContentWidth = 1200;

ThemeData buildNovaTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: NovaColors.primary).copyWith(
      primary: NovaColors.primary,
      onPrimary: NovaColors.white,
      secondary: NovaColors.secondary,
      onSecondary: NovaColors.white,
      tertiary: NovaColors.accent,
      surface: NovaColors.white,
      onSurface: NovaColors.text,
    ),
    scaffoldBackgroundColor: NovaColors.background,
  );

  return base.copyWith(
    textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
      bodyColor: NovaColors.text,
      displayColor: NovaColors.text,
    ),
  );
}

double pageSide(BuildContext context) {
  final w = MediaQuery.of(context).size.width;
  if (w > kMaxContentWidth + 64) return (w - kMaxContentWidth) / 2;
  return w < 600 ? 16 : 32;
}
