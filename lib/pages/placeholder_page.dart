import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/language_button.dart';
import '../widgets/ocean_scaffold.dart';
import 'fish_quiz_page.dart';

class PlaceholderPage extends StatelessWidget {
  final String language;

  const PlaceholderPage({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    final isArabic = language == 'ar';
    return OceanScaffold(
      isArabic: isArabic,
      title: isArabic ? 'اهلا بكم' : 'Welcome',
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cyan.withValues(alpha: 0.08),
                  border: Border.all(
                    color: AppColors.cyan.withValues(alpha: 0.3),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.cyan.withValues(alpha: 0.25),
                      blurRadius: 36,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.explore_rounded,
                  color: AppColors.aqua,
                  size: 44,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                isArabic ? 'هل أنت مستعد للغوص؟' : 'Ready to dive in?',
                textAlign: TextAlign.center,
                style: AppFonts.glowTitle(isArabic: isArabic, fontSize: 28),
              ),
              const SizedBox(height: 14),
              Text(
                isArabic
                    ? 'اختبر معلوماتك عن أعماق البحار'
                    : 'Test your knowledge of the deep sea',
                textAlign: TextAlign.center,
                style: AppFonts.body(isArabic: isArabic, fontSize: 16),
              ),
              const SizedBox(height: 48),
              LanguageButton(
                label: isArabic ? 'ابدأ الاختبار' : 'Start Quiz',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FishQuizPage(language: language),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
