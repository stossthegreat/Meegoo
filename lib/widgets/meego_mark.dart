import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// Meego — the parrot. Original geometric mascot, drawn in Flutter so it
/// stays sharp at any size and ships with zero asset weight.
///
/// Two flavours:
///   - [MeegoMark.compact] — a small profile-view head + beak, used in the
///     wordmark and tab chrome.
///   - [MeegoMark.hero] — a larger expressive head with a tuft, used on
///     onboarding, paywall, and lesson-completion screens.
class MeegoMark extends StatelessWidget {
  const MeegoMark({
    super.key,
    this.size = 32,
    this.expressive = false,
    this.color = AppColors.accent,
    this.beakColor = AppColors.accentDeep,
  });

  /// Compact wordmark variant.
  const MeegoMark.compact({
    super.key,
    this.size = 26,
    this.color = AppColors.accent,
    this.beakColor = AppColors.accentDeep,
  }) : expressive = false;

  /// Larger expressive variant for hero placements.
  const MeegoMark.hero({
    super.key,
    this.size = 88,
    this.color = AppColors.accent,
    this.beakColor = AppColors.accentDeep,
  }) : expressive = true;

  final double size;
  final bool expressive;
  final Color color;
  final Color beakColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MeegoPainter(
          color: color,
          beakColor: beakColor,
          expressive: expressive,
        ),
      ),
    );
  }
}

class _MeegoPainter extends CustomPainter {
  _MeegoPainter({
    required this.color,
    required this.beakColor,
    required this.expressive,
  });

  final Color color;
  final Color beakColor;
  final bool expressive;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w * 0.5, h * 0.52);
    final r = w * 0.42;

    final headPaint = Paint()..color = color;
    final beakPaint = Paint()..color = beakColor;
    final eyePaint = Paint()..color = Colors.white;
    final pupilPaint = Paint()..color = AppColors.ink;

    // Tuft (only on expressive). Three small leaves above the head.
    if (expressive) {
      final tuftPaint = Paint()..color = color;
      for (int i = -1; i <= 1; i++) {
        final tuftCenter =
            Offset(center.dx + i * w * 0.07, center.dy - r * 1.05);
        final path = Path()
          ..moveTo(tuftCenter.dx, tuftCenter.dy - h * 0.14)
          ..quadraticBezierTo(
            tuftCenter.dx + w * 0.04,
            tuftCenter.dy - h * 0.04,
            tuftCenter.dx,
            tuftCenter.dy + h * 0.02,
          )
          ..quadraticBezierTo(
            tuftCenter.dx - w * 0.04,
            tuftCenter.dy - h * 0.04,
            tuftCenter.dx,
            tuftCenter.dy - h * 0.14,
          )
          ..close();
        canvas.drawPath(path, tuftPaint);
      }
    }

    // Head — circle.
    canvas.drawCircle(center, r, headPaint);

    // Beak — curved triangle pointing right (parrot in profile).
    final beakStart = Offset(center.dx + r * 0.62, center.dy - r * 0.05);
    final beakTip = Offset(center.dx + r * 1.18, center.dy + r * 0.14);
    final beakBottom = Offset(center.dx + r * 0.55, center.dy + r * 0.28);
    final beakPath = Path()
      ..moveTo(beakStart.dx, beakStart.dy)
      ..quadraticBezierTo(
        center.dx + r * 1.05,
        center.dy - r * 0.10,
        beakTip.dx,
        beakTip.dy,
      )
      ..quadraticBezierTo(
        center.dx + r * 0.95,
        center.dy + r * 0.30,
        beakBottom.dx,
        beakBottom.dy,
      )
      ..close();
    canvas.drawPath(beakPath, beakPaint);

    // Eye — white circle with ink pupil.
    final eyeCenter = Offset(center.dx + r * 0.20, center.dy - r * 0.18);
    final eyeR = r * 0.18;
    canvas.drawCircle(eyeCenter, eyeR, eyePaint);
    canvas.drawCircle(
      Offset(eyeCenter.dx + eyeR * 0.18, eyeCenter.dy + eyeR * 0.05),
      eyeR * 0.55,
      pupilPaint,
    );
    // Highlight — tiny white speck on the pupil for life.
    canvas.drawCircle(
      Offset(eyeCenter.dx + eyeR * 0.05, eyeCenter.dy - eyeR * 0.18),
      eyeR * 0.18,
      Paint()..color = Colors.white,
    );

    // Optional cheek dot — only on expressive variant. Soft accent.
    if (expressive) {
      canvas.drawCircle(
        Offset(center.dx + r * 0.05, center.dy + r * 0.40),
        r * 0.10,
        Paint()..color = beakColor.withValues(alpha: 0.25),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MeegoPainter old) =>
      old.color != color ||
      old.beakColor != beakColor ||
      old.expressive != expressive;
}

/// A bouncy idle animation — used in onboarding and on the paywall hero.
/// The parrot sways gently, like a tiny dance.
class MeegoMarkAnimated extends StatefulWidget {
  const MeegoMarkAnimated({
    super.key,
    this.size = 96,
    this.expressive = true,
  });

  final double size;
  final bool expressive;

  @override
  State<MeegoMarkAnimated> createState() => _MeegoMarkAnimatedState();
}

class _MeegoMarkAnimatedState extends State<MeegoMarkAnimated>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final v = _ctrl.value;
        // Subtle rotation + bob.
        final angle = math.sin(v * math.pi * 2) * 0.04;
        final dy = math.sin(v * math.pi * 2 + 0.4) * 2.4;
        return Transform.translate(
          offset: Offset(0, dy),
          child: Transform.rotate(
            angle: angle,
            child: MeegoMark(
              size: widget.size,
              expressive: widget.expressive,
            ),
          ),
        );
      },
    );
  }
}
