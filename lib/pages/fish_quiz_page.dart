import 'package:flutter/material.dart';
import '../widgets/language_button.dart';
import '../widgets/safe_asset_image.dart';
import 'fish_quiz_page2.dart';

class FishQuizPage extends StatelessWidget {
  final String language;
  final int score;

  const FishQuizPage({super.key, required this.language, this.score = 0});

  void _showResult(BuildContext context, bool isCorrect, bool isArabic) {
    final newScore = score + (isCorrect ? 1 : 0);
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
            const SizedBox(height: 8),
            Text(
              isArabic ? 'السؤال التالي...' : 'Next question...',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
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
                    builder: (_) => FishQuizPage2(language: language, score: newScore),
                  ),
                );
              },
              child: Text(
                isArabic ? 'التالي' : 'Next',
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
      backgroundColor: const Color(0xFF0A2E5C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A2E5C),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          isArabic ? 'السؤال ١' : 'Question 1',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              SafeAssetImage(assetPath: 'assets/images/page1.png', heroTag: 'quiz1-image'),
              const SizedBox(height: 28),
              Text(
                isArabic
                    ? 'هل هاذا من البحر العميق ؟'
                    : 'Is this from the deep sea?',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              LanguageButton(
                label: isArabic ? 'من البحر العميق' : 'From The Deep Sea',
                onTap: () => _showResult(context, false, isArabic),
              ),
              const SizedBox(height: 16),
              LanguageButton(
                label: isArabic ? 'ليس من البحر العميق' : 'Not From The Deep Sea',
                onTap: () => _showResult(context, true, isArabic),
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
