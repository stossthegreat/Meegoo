import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'tokens.dart';

class AppTheme {
  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    final inter = GoogleFonts.interTextTheme(base.textTheme);
    final fraunces = GoogleFonts.frauncesTextTheme(base.textTheme);

    final textTheme = inter.copyWith(
      displayLarge: fraunces.displayLarge?.copyWith(
        fontSize: 56,
        height: 1.02,
        letterSpacing: -1.6,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
      ),
      displayMedium: fraunces.displayMedium?.copyWith(
        fontSize: 44,
        height: 1.05,
        letterSpacing: -1.2,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
      ),
      displaySmall: fraunces.displaySmall?.copyWith(
        fontSize: 34,
        height: 1.08,
        letterSpacing: -0.8,
        fontWeight: FontWeight.w500,
        color: AppColors.ink,
      ),
      headlineLarge: inter.headlineLarge?.copyWith(
        fontSize: 28,
        height: 1.15,
        letterSpacing: -0.5,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      headlineMedium: inter.headlineMedium?.copyWith(
        fontSize: 22,
        height: 1.2,
        letterSpacing: -0.3,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      titleLarge: inter.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
        letterSpacing: -0.2,
      ),
      titleMedium: inter.titleMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
        letterSpacing: -0.1,
      ),
      bodyLarge: inter.bodyLarge?.copyWith(
        fontSize: 17,
        height: 1.45,
        color: AppColors.ink,
      ),
      bodyMedium: inter.bodyMedium?.copyWith(
        fontSize: 15,
        height: 1.5,
        color: AppColors.inkSoft,
      ),
      bodySmall: inter.bodySmall?.copyWith(
        fontSize: 13,
        height: 1.4,
        color: AppColors.mute,
      ),
      labelLarge: inter.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: AppColors.ink,
      ),
      labelMedium: inter.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.6,
        color: AppColors.mute,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.canvas,
      colorScheme: const ColorScheme.light(
        primary: AppColors.accent,
        onPrimary: Colors.white,
        secondary: AppColors.ink,
        onSecondary: Colors.white,
        surface: AppColors.canvas,
        onSurface: AppColors.ink,
        error: Color(0xFFD93B1C),
        onError: Colors.white,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        iconTheme: const IconThemeData(color: AppColors.ink, size: 22),
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      iconTheme: const IconThemeData(color: AppColors.ink, size: 22),
      dividerTheme: const DividerThemeData(
        color: AppColors.hairline,
        thickness: 1,
        space: 1,
      ),
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
    );
  }
}
