import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// The voice FAB. Big, accent-filled, lives bottom-center of the home shell.
///
/// Idle: still circle, mic icon, very subtle slow halo.
/// Pressed/active: three concentric ripple rings expanding outward, plus a
/// five-bar audio waveform replacing the mic icon. The whole thing is the
/// "talk to your teacher" gesture across every tab.
class VoiceFab extends StatefulWidget {
  const VoiceFab({
    super.key,
    required this.onTap,
    this.size = 92,
  });

  final VoidCallback onTap;
  final double size;

  @override
  State<VoiceFab> createState() => _VoiceFabState();
}

class _VoiceFabState extends State<VoiceFab>
    with TickerProviderStateMixin {
  late final AnimationController _ripple;
  late final AnimationController _wave;
  late final AnimationController _idleHalo;
  bool _active = false;

  @override
  void initState() {
    super.initState();
    _ripple = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _wave = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _idleHalo = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ripple.dispose();
    _wave.dispose();
    _idleHalo.dispose();
    super.dispose();
  }

  void _press() async {
    if (_active) return;
    setState(() => _active = true);
    _ripple.repeat();
    _wave.repeat();
    widget.onTap();
    // Hold the active state briefly so the press feels tactile even after
    // navigation. Real voice integration will own this lifecycle.
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _active = false);
    _ripple.stop();
    _ripple.reset();
    _wave.stop();
    _wave.reset();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final ringSpread = size * 1.9;

    return SizedBox(
      width: ringSpread,
      height: ringSpread,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Idle slow halo — multi-layer, breathing, gives the FAB presence
          // without animating loudly.
          AnimatedBuilder(
            animation: _idleHalo,
            builder: (_, __) {
              if (_active) return const SizedBox.shrink();
              final v = _idleHalo.value;
              return Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: size + 38 + 8 * v,
                    height: size + 38 + 8 * v,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.accent
                          .withValues(alpha: 0.04 + 0.03 * v),
                    ),
                  ),
                  Container(
                    width: size + 18 + 6 * v,
                    height: size + 18 + 6 * v,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.accent
                          .withValues(alpha: 0.07 + 0.05 * v),
                    ),
                  ),
                ],
              );
            },
          ),
          // Active expanding ripples — three rings at staggered phases.
          if (_active)
            AnimatedBuilder(
              animation: _ripple,
              builder: (_, __) {
                return Stack(
                  alignment: Alignment.center,
                  children: List.generate(3, (i) {
                    final phase = (_ripple.value + i / 3) % 1.0;
                    final scale = size + (ringSpread - size) * phase;
                    final opacity = (1 - phase) * 0.45;
                    return Container(
                      width: scale,
                      height: scale,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.accent.withValues(alpha: opacity),
                          width: 2,
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          // The button itself.
          GestureDetector(
            onTap: _press,
            child: AnimatedScale(
              scale: _active ? 1.05 : 1.0,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // Soft radial gradient gives the FAB the "oozing" depth
                  // without compromising the flat-white aesthetic of the
                  // rest of the app.
                  gradient: const RadialGradient(
                    center: Alignment(-0.2, -0.4),
                    radius: 0.95,
                    colors: [
                      Color(0xFFFF6B49),
                      AppColors.accent,
                      AppColors.accentDeep,
                    ],
                    stops: [0.0, 0.55, 1.0],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.40),
                      blurRadius: 32,
                      spreadRadius: 2,
                      offset: const Offset(0, 12),
                    ),
                    BoxShadow(
                      color: AppColors.accentDeep.withValues(alpha: 0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: _active
                      ? _Waveform(
                          controller: _wave,
                          color: Colors.white,
                          size: size * 0.46,
                        )
                      : Icon(
                          Icons.mic_rounded,
                          color: Colors.white,
                          size: size * 0.46,
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Five vertical bars, each oscillating with its own phase. Siri-style.
class _Waveform extends StatelessWidget {
  const _Waveform({
    required this.controller,
    required this.color,
    required this.size,
  });

  final AnimationController controller;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return CustomPaint(
          size: Size(size * 1.3, size),
          painter: _WaveformPainter(
            value: controller.value,
            color: color,
          ),
        );
      },
    );
  }
}

class _WaveformPainter extends CustomPainter {
  _WaveformPainter({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width / 18;

    const bars = 5;
    final spacing = size.width / (bars + 1);
    for (int i = 0; i < bars; i++) {
      final phase = (value * 2 * math.pi) + i * 0.85;
      final amp = 0.25 + 0.55 * (0.5 + 0.5 * math.sin(phase));
      final h = size.height * amp;
      final x = spacing * (i + 1);
      final yTop = (size.height - h) / 2;
      final yBottom = yTop + h;
      canvas.drawLine(Offset(x, yTop), Offset(x, yBottom), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter old) =>
      old.value != value || old.color != color;
}
