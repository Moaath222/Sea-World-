import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../widgets/language_button.dart';
import '../widgets/ocean_scaffold.dart';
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

  Widget _scoreRow({
    required bool isArabic,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppFonts.body(
            isArabic: isArabic,
            fontSize: 17,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppFonts.of(
            isArabic: false,
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.aqua,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final language = widget.language;
    final quiz1Score = widget.quiz1Score;
    final quiz2Score = widget.quiz2Score;
    final isArabic = language == 'ar';

    return OceanScaffold(
      isArabic: isArabic,
      title: isArabic ? 'النتيجة النهائية' : 'Final Results',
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
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: AppColors.trophy,
                  size: 64,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                isArabic
                    ? 'تهانينا، لقد أكملت كلا الاختبارين!'
                    : 'Congratulations, you have completed both tests!',
                textAlign: TextAlign.center,
                style: AppFonts.glowTitle(isArabic: isArabic, fontSize: 24),
              ),
              const SizedBox(height: 40),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                decoration: BoxDecoration(
                  color: AppColors.cyan.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.cyan.withValues(alpha: 0.25),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.cyan.withValues(alpha: 0.10),
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _scoreRow(
                      isArabic: isArabic,
                      label: isArabic ? 'الاختبار الأول' : 'Quiz 1',
                      value: '$quiz1Score / 10',
                    ),
                    const SizedBox(height: 14),
                    Divider(color: AppColors.cyan.withValues(alpha: 0.15)),
                    const SizedBox(height: 14),
                    _scoreRow(
                      isArabic: isArabic,
                      label: isArabic ? 'الاختبار الثاني' : 'Quiz 2',
                      value: '$quiz2Score / 4',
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
  }
}
