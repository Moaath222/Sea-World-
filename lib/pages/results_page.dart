import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/language_button.dart';
import '../widgets/ocean_scaffold.dart';
import 'fish_quiz_page.dart';
import 'quiz2_reef_page.dart';

class ResultsPage extends StatelessWidget {
  final String language;
  final int score;
  final int total;

  const ResultsPage({
    super.key,
    required this.language,
    required this.score,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = language == 'ar';
    final passed = score >= total / 2;

    return OceanScaffold(
      isArabic: isArabic,
      title: isArabic ? 'النتيجة' : 'Results',
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.trophy.withValues(alpha: 0.10),
                  border: Border.all(
                    color: AppColors.trophy.withValues(alpha: 0.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.trophy.withValues(alpha: 0.3),
                      blurRadius: 40,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Icon(
                  passed ? Icons.emoji_events_rounded : Icons.sentiment_neutral_rounded,
                  color: AppColors.trophy,
                  size: 64,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                '$score / $total',
                textAlign: TextAlign.center,
                style: AppFonts.glowTitle(isArabic: false, fontSize: 48),
              ),
              const SizedBox(height: 16),
              Text(
                isArabic
                    ? 'لقد أجبت على $score من $total سؤال بشكل صحيح!'
                    : 'You got $score from $total answers right!',
                textAlign: TextAlign.center,
                style: AppFonts.heading(isArabic: isArabic, fontSize: 20),
              ),
              const SizedBox(height: 48),
              LanguageButton(
                label: isArabic ? 'أعد المحاولة' : 'Restart Quiz',
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) => FishQuizPage(language: language, score: 0),
                    ),
                    (route) => route.isFirst,
                  );
                },
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'اختبار ٢' : 'Quiz 2 Test',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Quiz2ReefPage(language: language, quiz1Score: score),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
