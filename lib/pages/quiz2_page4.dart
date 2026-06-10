import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/language_button.dart';
import '../widgets/ocean_scaffold.dart';
import '../widgets/quiz_result_dialog.dart';
import '../widgets/safe_asset_image.dart';
import 'combined_results_page.dart';

class Quiz2Page4 extends StatelessWidget {
  final String language;
  final int quiz1Score;
  final int quiz2Score;

  const Quiz2Page4({
    super.key,
    required this.language,
    required this.quiz1Score,
    this.quiz2Score = 0,
  });

  void _showResult(BuildContext context, bool isCorrect, bool isArabic) {
    final newQuiz2Score = quiz2Score + (isCorrect ? 1 : 0);
    showQuizResultDialog(
      context,
      isCorrect: isCorrect,
      isArabic: isArabic,
      correctAnswerText: isArabic
          ? 'الإجابة الصحيحة: بحار الكاريبي'
          : 'Correct answer: Caribbean Seas',
      nextLabel: isArabic ? 'النتيجة النهائية' : 'Final Results',
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CombinedResultsPage(
            language: language,
            quiz1Score: quiz1Score,
            quiz2Score: newQuiz2Score,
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
      title: isArabic ? 'اختبار ٢ - السؤال ٤' : 'Quiz 2 - Question 4',
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: 4 / 4,
                  minHeight: 6,
                  backgroundColor: AppColors.cyan.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation(AppColors.cyan),
                ),
              ),
              const SizedBox(height: 24),
              SafeAssetImage(assetPath: 'assets/images/quiz24.png', height: 260, heroTag: 'quiz2-image'),
              const SizedBox(height: 10),
              Text(
                isArabic
                    ? 'تصوير: د. أنتوني آر. بيتشيولو / NOAA'
                    : 'Image credit: Dr. Anthony R. Picciolo / NOAA',
                textAlign: TextAlign.center,
                style: AppFonts.caption(isArabic: isArabic),
              ),
              const SizedBox(height: 24),
              Text(
                isArabic
                    ? 'إلى أي شعاب مرجانية يعود هذا المشهد؟'
                    : 'Which reef is home to this coral scene?',
                textAlign: TextAlign.center,
                style: AppFonts.heading(isArabic: isArabic, fontSize: 22),
              ),
              const SizedBox(height: 32),
              LanguageButton(
                label: isArabic ? 'شعاب البحر الأحمر' : 'Red Sea Reefs',
                onTap: () => _showResult(context, false, isArabic),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'شعاب المحيط الهادئ' : 'Pacific Reefs',
                onTap: () => _showResult(context, false, isArabic),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'شعاب فلوريدا' : 'Florida Reef',
                onTap: () => _showResult(context, false, isArabic),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'بحار الكاريبي' : 'Caribbean Seas',
                onTap: () => _showResult(context, true, isArabic),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
