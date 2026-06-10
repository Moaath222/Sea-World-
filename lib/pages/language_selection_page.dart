import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/language_button.dart';
import '../widgets/ocean_background.dart';
import 'placeholder_page.dart';

class LanguageSelectionPage extends StatelessWidget {
  const LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const OceanBackground(),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.cyan.withValues(alpha: 0.08),
                        border: Border.all(
                          color: AppColors.cyan.withValues(alpha: 0.3),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.cyan.withValues(alpha: 0.25),
                            blurRadius: 40,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.waves_rounded,
                        color: AppColors.aqua,
                        size: 52,
                      ),
                    ),
                    const SizedBox(height: 36),
                    Text(
                      'Welcome',
                      textAlign: TextAlign.center,
                      style: AppFonts.glowTitle(isArabic: false, fontSize: 42),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'اهلاً بكم',
                      textAlign: TextAlign.center,
                      style: AppFonts.glowTitle(isArabic: true, fontSize: 38),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: 64,
                      height: 3,
                      decoration: BoxDecoration(
                        gradient: AppColors.buttonGradient,
                        borderRadius: BorderRadius.circular(2),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.cyan.withValues(alpha: 0.5),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'DEEPSEA QUIZ',
                      textAlign: TextAlign.center,
                      style: AppFonts.of(
                        isArabic: false,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                        letterSpacing: 5,
                      ),
                    ),
                    const SizedBox(height: 56),
                    LanguageButton(
                      label: 'English',
                      onTap: () => _navigate(context, 'en'),
                    ),
                    const SizedBox(height: 20),
                    LanguageButton(
                      label: 'العربية',
                      onTap: () => _navigate(context, 'ar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _navigate(BuildContext context, String lang) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PlaceholderPage(language: lang)),
    );
  }
}
