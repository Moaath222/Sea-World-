import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Deep-ocean backdrop: navy gradient, soft bioluminescent glows,
/// drifting light particles and layered waves along the bottom.
class OceanBackground extends StatelessWidget {
  const OceanBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.oceanGradient),
          ),
          // Bioluminescent glow pools.
          const _GlowOrb(top: -90, left: -70, size: 280, opacity: 0.10),
          const _GlowOrb(top: 180, right: -110, size: 260, opacity: 0.07),
          const _GlowOrb(bottom: -60, left: 40, size: 320, opacity: 0.08),
          // Drifting light particles.
          const _Particle(top: 0.16, left: 0.18, size: 5, opacity: 0.55),
          const _Particle(top: 0.24, left: 0.78, size: 3, opacity: 0.40),
          const _Particle(top: 0.38, left: 0.10, size: 3, opacity: 0.35),
          const _Particle(top: 0.46, left: 0.88, size: 4, opacity: 0.45),
          const _Particle(top: 0.60, left: 0.30, size: 3, opacity: 0.30),
          const _Particle(top: 0.72, left: 0.70, size: 5, opacity: 0.40),
          const _Particle(top: 0.84, left: 0.16, size: 3, opacity: 0.30),
          const _Particle(top: 0.90, left: 0.55, size: 4, opacity: 0.35),
          // Layered waves at the bottom.
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomPaint(
              size: const Size(double.infinity, 160),
              painter: _WavePainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final double size;
  final double opacity;

  const _GlowOrb({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.size,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              AppColors.cyan.withValues(alpha: opacity),
              AppColors.cyan.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}

class _Particle extends StatelessWidget {
  /// [top] and [left] are fractions of the screen size.
  final double top;
  final double left;
  final double size;
  final double opacity;

  const _Particle({
    required this.top,
    required this.left,
    required this.size,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return Positioned(
      top: screen.height * top,
      left: screen.width * left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.aqua.withValues(alpha: opacity),
          boxShadow: [
            BoxShadow(
              color: AppColors.aqua.withValues(alpha: opacity * 0.8),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final back = Paint()
      ..color = AppColors.cyan.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;
    final front = Paint()
      ..color = AppColors.cyan.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    final backWave = Path()
      ..moveTo(0, size.height * 0.45)
      ..cubicTo(
        size.width * 0.25,
        size.height * 0.20,
        size.width * 0.55,
        size.height * 0.70,
        size.width,
        size.height * 0.35,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(backWave, back);

    final frontWave = Path()
      ..moveTo(0, size.height * 0.75)
      ..cubicTo(
        size.width * 0.30,
        size.height * 0.50,
        size.width * 0.65,
        size.height * 1.00,
        size.width,
        size.height * 0.65,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(frontWave, front);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
