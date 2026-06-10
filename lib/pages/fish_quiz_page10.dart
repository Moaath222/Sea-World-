import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/language_button.dart';
import '../widgets/ocean_scaffold.dart';
import '../widgets/quiz_result_dialog.dart';
import '../widgets/safe_asset_image.dart';
import 'results_page.dart';

class FishQuizPage10 extends StatelessWidget {
  final String language;
  final int score;

  const FishQuizPage10({super.key, required this.language, this.score = 0});

  void _showResult(BuildContext context, bool isCorrect, bool isArabic) {
    final newScore = score + (isCorrect ? 1 : 0);
    showQuizResultDialog(
      context,
      isCorrect: isCorrect,
      isArabic: isArabic,
      nextLabel: isArabic ? 'النتيجة' : 'See Results',
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultsPage(
            language: language,
            score: newScore,
            total: 10,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = language == 'ar';

    return OceanScaffold(
      isArabic: isArabic,
      title: isArabic ? 'السؤال ١٠' : 'Question 10',
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: 10 / 10,
                  minHeight: 6,
                  backgroundColor: AppColors.cyan.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation(AppColors.cyan),
                ),
              ),
              const SizedBox(height: 24),
              SafeAssetImage(assetPath: 'assets/images/page10.png', heroTag: 'quiz1-image'),
              const SizedBox(height: 28),
              Text(
                isArabic
                    ? 'هل البحر العميق موطن هذا الحيوان؟'
                    : 'Does this animal call the deep sea home?',
                textAlign: TextAlign.center,
                style: AppFonts.heading(isArabic: isArabic, fontSize: 22),
              ),
              const SizedBox(height: 32),
              LanguageButton(
                label: isArabic ? 'من البحر العميق' : 'From The Deep Sea',
                onTap: () => _showResult(context, true, isArabic),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'ليس من البحر العميق' : 'Not From The Deep Sea',
                onTap: () => _showResult(context, false, isArabic),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
