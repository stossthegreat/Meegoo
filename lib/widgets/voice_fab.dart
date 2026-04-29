import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// The voice FAB. A wide rectangle with sharp-ish edges and a row of vertical
/// bars inside that breathe at idle and dance like an audio waveform when
/// the user is mid-utterance. Lives bottom-center of the home shell on every
/// tab — same affordance everywhere: "talk to your teacher".
class VoiceFab extends StatefulWidget {
  const VoiceFab({
    super.key,
    required this.onTap,
    this.width = 232,
    this.height = 80,
  });

  final VoidCallback onTap;
  final double width;
  final double height;

  @override
  State<VoiceFab> createState() => _VoiceFabState();
}

class _VoiceFabState extends State<VoiceFab>
    with TickerProviderStateMixin {
  late final AnimationController _wave;
  late final AnimationController _idle;
  late final AnimationController _press;
  bool _active = false;

  @override
  void initState() {
    super.initState();
    _idle = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _wave = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
  }

  @override
  void dispose() {
    _wave.dispose();
    _idle.dispose();
    _press.dispose();
    super.dispose();
  }

  Future<void> _trigger() async {
    if (_active) return;
    setState(() => _active = true);
    _press.forward();
    _wave.repeat();
    widget.onTap();
    // Tactile dwell so the press feels real even after the navigation.
    // Real voice integration will own this lifecycle.
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _active = false);
    _press.reverse();
    _wave.stop();
    _wave.reset();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _trigger,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: Listenable.merge([_idle, _wave, _press]),
        builder: (context, _) {
          final pressV = _press.value;
          // Outer ambient halo — soft ember bloom, very subtle, gives the
          // bar weight without breaking the flat-white aesthetic.
          return Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              _Halo(
                width: widget.width + 36 + 8 * _idle.value,
                height: widget.height + 22 + 6 * _idle.value,
                opacity: 0.04 + 0.04 * _idle.value + 0.06 * pressV,
                radius: 14,
              ),
              _Halo(
                width: widget.width + 14 + 6 * _idle.value,
                height: widget.height + 10 + 4 * _idle.value,
                opacity: 0.07 + 0.05 * _idle.value + 0.10 * pressV,
                radius: 10,
              ),
              Transform.scale(
                scale: 1.0 + pressV * 0.03,
                child: Container(
                  width: widget.width,
                  height: widget.height,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFF6B49),
                        AppColors.accent,
                        AppColors.accentDeep,
                      ],
                      stops: [0.0, 0.55, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.42),
                        blurRadius: 36,
                        spreadRadius: 1,
                        offset: const Offset(0, 14),
                      ),
                      BoxShadow(
                        color: AppColors.accentDeep.withValues(alpha: 0.20),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: CustomPaint(
                    painter: _BarsPainter(
                      activeAmount: _active ? 1.0 : 0.0,
                      idlePhase: _idle.value,
                      wavePhase: _wave.value,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Halo extends StatelessWidget {
  const _Halo({
    required this.width,
    required this.height,
    required this.opacity,
    required this.radius,
  });
  final double width;
  final double height;
  final double opacity;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: opacity.clamp(0, 1)),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

/// Paints the row of vertical waveform bars inside the FAB.
///
/// At idle, the bars sit at a small uniform height with a gentle breathing
/// modulation. As `activeAmount` ramps to 1 the bars spring to varying
/// heights driven by per-bar sine phases — the classic audio-recording
/// dance, but big and unmistakable.
class _BarsPainter extends CustomPainter {
  _BarsPainter({
    required this.activeAmount,
    required this.idlePhase,
    required this.wavePhase,
  });

  final double activeAmount;
  final double idlePhase;
  final double wavePhase;

  static const int _barCount = 9;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final barWidth = size.width * 0.045;
    paint.strokeWidth = barWidth;

    final spacing = size.width / (_barCount + 1);
    final centerY = size.height / 2;
    final maxH = size.height * 0.66;
    final idleH = size.height * 0.18;

    // Smooth interp between idle uniform height and active varying heights.
    for (int i = 0; i < _barCount; i++) {
      final x = spacing * (i + 1);

      // Idle modulation — subtle, breathing.
      final idleMod =
          0.5 + 0.5 * math.sin(idlePhase * math.pi * 2 + i * 0.45);
      final idleHeight = idleH * (0.85 + 0.15 * idleMod);

      // Active waveform — varied heights driven by per-bar phase.
      final wavePh = wavePhase * math.pi * 2 + i * 0.85;
      final waveAmp = 0.3 + 0.7 * (0.5 + 0.5 * math.sin(wavePh));
      final waveHeight = maxH * waveAmp;

      // Lerp between idle and active based on activeAmount.
      final h = idleHeight + (waveHeight - idleHeight) * activeAmount;

      canvas.drawLine(
        Offset(x, centerY - h / 2),
        Offset(x, centerY + h / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BarsPainter old) =>
      old.activeAmount != activeAmount ||
      old.idlePhase != idlePhase ||
      old.wavePhase != wavePhase;
}
