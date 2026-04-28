import 'package:flutter/material.dart';

/// Design tokens for the app. One accent. Lots of white. Warm hairlines.
class AppColors {
  /// Pure shiny white. The whole app sits on this — no off-white, no warm
  /// paper. We use hairlines (and the single accent) for separation, never
  /// background tints.
  static const Color canvas = Color(0xFFFFFFFF);
  static const Color paper = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF0A0A0C);
  static const Color inkSoft = Color(0xFF3A3A3F);
  static const Color mute = Color(0xFF8E8E94);
  static const Color faint = Color(0xFFCDCDD2);
  static const Color hairline = Color(0xFFECECEE);
  static const Color hairlineStrong = Color(0xFFD9D9DD);

  /// The single accent. A confident ember — warm, voice-first, premium.
  static const Color accent = Color(0xFFFF4F2E);
  static const Color accentDeep = Color(0xFFD93B1C);
  static const Color accentSoft = Color(0xFFFFE9E2);
}

class AppRadius {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 20;
  static const double xl = 28;
  static const double pill = 999;
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}
