import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/language_button.dart';
import '../widgets/ocean_scaffold.dart';
import '../widgets/quiz_result_dialog.dart';
import '../widgets/safe_asset_image.dart';
import 'quiz2_page3.dart';

class Quiz2Page2 extends StatelessWidget {
  final String language;
  final int quiz1Score;
  final int quiz2Score;

  const Quiz2Page2({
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
          ? 'الإجابة الصحيحة: شعاب المحيط الهادئ'
          : 'Correct answer: Pacific Reefs',
      nextLabel: isArabic ? 'التالي' : 'Next',
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Quiz2Page3(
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
      title: isArabic ? 'اختبار ٢ - السؤال ٢' : 'Quiz 2 - Question 2',
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: 2 / 4,
                  minHeight: 6,
                  backgroundColor: AppColors.cyan.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation(AppColors.cyan),
                ),
              ),
              const SizedBox(height: 24),
              SafeAssetImage(assetPath: 'assets/images/quiz22.png', heroTag: 'quiz2-image'),
              const SizedBox(height: 10),
              Text(
                isArabic
                    ? 'تصوير: كيفن لينو / NOAA'
                    : 'Image credit: Kevin Lino / NOAA',
                textAlign: TextAlign.center,
                style: AppFonts.caption(isArabic: isArabic),
              ),
              const SizedBox(height: 24),
              Text(
                isArabic
                    ? 'هل يمكنك التعرف على الشعاب المرجانية في هذه الصورة؟'
                    : 'Can you identify the reef in this photo?',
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
                onTap: () => _showResult(context, true, isArabic),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'شعاب فلوريدا' : 'Florida Reef',
                onTap: () => _showResult(context, false, isArabic),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'بحار الكاريبي' : 'Caribbean Seas',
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
