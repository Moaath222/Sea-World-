import 'package:flutter/material.dart';
import '../widgets/language_button.dart';
import 'fish_quiz_page.dart';

class PlaceholderPage extends StatelessWidget {
  final String language;

  const PlaceholderPage({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    final isArabic = language == 'ar';
    return Scaffold(
      backgroundColor: const Color(0xFF0A2E5C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A2E5C),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          isArabic ? 'اهلا بكم' : 'Welcome',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isArabic ? 'صفحة العربية' : 'English Page',
              style: const TextStyle(color: Colors.white, fontSize: 24),
            ),
            const SizedBox(height: 40),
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
    );
  }
}
