import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/language_button.dart';
import 'language_selection_page.dart';

class CombinedResultsPage extends StatefulWidget {
  final String language;
  final int quiz1Score;
  final int quiz2Score;

  const CombinedResultsPage({
    super.key,
    required this.language,
    required this.quiz1Score,
    required this.quiz2Score,
  });

  @override
  State<CombinedResultsPage> createState() => _CombinedResultsPageState();
}

class _CombinedResultsPageState extends State<CombinedResultsPage> {
  @override
  void initState() {
    super.initState();
    HapticFeedback.heavyImpact();
  }

  @override
  Widget build(BuildContext context) {
    final language = widget.language;
    final quiz1Score = widget.quiz1Score;
    final quiz2Score = widget.quiz2Score;
    final isArabic = language == 'ar';

    final Widget content = Scaffold(
      backgroundColor: const Color(0xFF0A2E5C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A2E5C),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          isArabic ? 'النتيجة النهائية' : 'Final Results',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, color: Colors.amber, size: 80),
              const SizedBox(height: 24),
              Text(
                isArabic
                    ? 'تهانينا، لقد أكملت كلا الاختبارين!'
                    : 'Congratulations, you have completed both tests!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      isArabic
                          ? 'الاختبار الأول: $quiz1Score / 10'
                          : 'Quiz 1: $quiz1Score / 10',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: Colors.white24),
                    const SizedBox(height: 12),
                    Text(
                      isArabic
                          ? 'الاختبار الثاني: $quiz2Score / 4'
                          : 'Quiz 2: $quiz2Score / 4',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              LanguageButton(
                label: isArabic ? 'العودة إلى الصفحة الرئيسية' : 'Back to Home',
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) => const LanguageSelectionPage(),
                    ),
                    (route) => false,
                  );
                },
              ),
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
