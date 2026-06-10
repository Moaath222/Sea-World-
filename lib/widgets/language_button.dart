import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

/// Primary action button: pill shape, deep-teal-to-cyan gradient,
/// bioluminescent glow, and a smooth press-down scale animation.
/// Picks the Cairo or Nunito font automatically from the label's script.
class LanguageButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  /// Kept for backwards compatibility with existing call sites;
  /// the themed gradient always takes precedence.
  final Color? color;

  const LanguageButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  State<LanguageButton> createState() => _LanguageButtonState();
}

class _LanguageButtonState extends State<LanguageButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) => _setPressed(false),
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 280,
          height: 58,
          decoration: BoxDecoration(
            gradient: AppColors.buttonGradient,
            borderRadius: BorderRadius.circular(29),
            border: Border.all(
              color: AppColors.aqua.withValues(alpha: 0.35),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.cyan.withValues(alpha: _pressed ? 0.20 : 0.35),
                blurRadius: _pressed ? 12 : 22,
                spreadRadius: _pressed ? 0 : 1,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: AppColors.abyss.withValues(alpha: 0.45),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.forText(
                  widget.label,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.onGradientText,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
