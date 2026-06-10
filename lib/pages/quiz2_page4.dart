import 'package:flutter/material.dart';
import '../widgets/language_button.dart';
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
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF0A2E5C),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isCorrect ? Icons.check_circle : Icons.cancel,
              color: isCorrect ? Colors.greenAccent : Colors.redAccent,
              size: 72,
            ),
            const SizedBox(height: 16),
            Text(
              isCorrect
                  ? (isArabic ? 'إجابة صحيحة!' : 'Correct!')
                  : (isArabic ? 'إجابة خاطئة!' : 'Wrong!'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (!isCorrect) ...[
              const SizedBox(height: 8),
              Text(
                isArabic
                    ? 'الإجابة الصحيحة: بحار الكاريبي'
                    : 'Correct answer: Caribbean Seas',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ],
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                if (!context.mounted) return;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CombinedResultsPage(
                      language: language,
                      quiz1Score: quiz1Score,
                      quiz2Score: newQuiz2Score,
                    ),
                  ),
                );
              },
              child: Text(
                isArabic ? 'النتيجة النهائية' : 'Final Results',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = language == 'ar';

    final Widget content = Scaffold(
      backgroundColor: const Color(0xFFC0C0C0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFC0C0C0),
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Text(
          isArabic ? 'اختبار ٢ - السؤال ٤' : 'Quiz 2 - Question 4',
          style: const TextStyle(color: Colors.black87),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              SafeAssetImage(assetPath: 'assets/images/quiz24.png', height: 260, heroTag: 'quiz2-image'),
              const SizedBox(height: 8),
              Text(
                isArabic
                    ? 'تصوير: د. أنتوني آر. بيتشيولو / NOAA'
                    : 'Image credit: Dr. Anthony R. Picciolo / NOAA',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                isArabic
                    ? 'إلى أي شعاب مرجانية تنتمي هذه الصورة؟'
                    : 'What Reef does that picture belong to?',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              LanguageButton(
                label: isArabic ? 'شعاب البحر الأحمر' : 'Red Sea Reefs',
                onTap: () => _showResult(context, false, isArabic),
                color: const Color(0xFF0A2E5C),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'شعاب المحيط الهادئ' : 'Pacific Reefs',
                onTap: () => _showResult(context, false, isArabic),
                color: const Color(0xFF0A2E5C),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'شعاب فلوريدا' : 'Florida Reef',
                onTap: () => _showResult(context, false, isArabic),
                color: const Color(0xFF0A2E5C),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'بحار الكاريبي' : 'Caribbean Seas',
                onTap: () => _showResult(context, true, isArabic),
                color: const Color(0xFF0A2E5C),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );

    if (isArabic) {
      return Directionality(textDirection: TextDirection.rtl, child: content);
    }
    return content;
  }
}
