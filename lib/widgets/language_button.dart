import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LanguageButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const LanguageButton({super.key, required this.label, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 60,
      child: ElevatedButton(
        onPressed: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? const Color(0xFFCC1F1F),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          elevation: 4,
        ),
        child: Text(label, textAlign: TextAlign.center),
      ),
    );
  }
}
