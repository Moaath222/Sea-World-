import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'ocean_background.dart';

/// Standard page chrome: ocean gradient backdrop, transparent app bar
/// with language-aware typography, and RTL wrapping for Arabic.
class OceanScaffold extends StatelessWidget {
  final String? title;
  final bool isArabic;
  final Widget body;

  const OceanScaffold({
    super.key,
    this.title,
    required this.isArabic,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final Widget content = Stack(
      fit: StackFit.expand,
      children: [
        const OceanBackground(),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: title == null
              ? null
              : AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  centerTitle: true,
                  iconTheme: const IconThemeData(color: AppColors.textPrimary),
                  title: Text(
                    title!,
                    style: AppFonts.of(
                      isArabic: isArabic,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
          body: SafeArea(child: body),
        ),
      ],
    );

    if (isArabic) {
      return Directionality(textDirection: TextDirection.rtl, child: content);
    }
    return content;
  }
}
