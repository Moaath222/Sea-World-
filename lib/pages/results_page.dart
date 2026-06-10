import 'package:flutter/material.dart';
import '../widgets/language_button.dart';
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

    final Widget content = Scaffold(
      backgroundColor: const Color(0xFF0A2E5C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A2E5C),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          isArabic ? 'النتيجة' : 'Results',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              score >= total / 2 ? Icons.emoji_events : Icons.sentiment_neutral,
              color: Colors.amber,
              size: 80,
            ),
            const SizedBox(height: 24),
            Text(
              isArabic
                  ? 'لقد أجبت على $score من $total سؤال بشكل صحيح!'
                  : 'You got $score from $total answers right!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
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
    );

    if (isArabic) {
      return Directionality(textDirection: TextDirection.rtl, child: content);
    }
    return content;
  }
}
