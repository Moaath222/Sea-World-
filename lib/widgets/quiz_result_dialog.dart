import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Themed correct/wrong feedback dialog shared by every quiz question.
/// [onNext] runs after the dialog is popped, with the page's own context.
void showQuizResultDialog(
  BuildContext context, {
  required bool isCorrect,
  required bool isArabic,
  String? correctAnswerText,
  String? subtitle,
  required String nextLabel,
  required VoidCallback onNext,
}) {
  final accent = isCorrect ? AppColors.correct : AppColors.wrong;

  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: AppColors.abyss.withValues(alpha: 0.75),
    builder: (dialogContext) => Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.fromLTRB(28, 32, 28, 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.oceanMid, AppColors.oceanBottom],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: AppColors.cyan.withValues(alpha: 0.25),
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.18),
                blurRadius: 40,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.withValues(alpha: 0.12),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.35),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Icon(
                  isCorrect ? Icons.check_rounded : Icons.close_rounded,
                  color: accent,
                  size: 48,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                isCorrect
                    ? (isArabic ? 'إجابة صحيحة!' : 'Correct!')
                    : (isArabic ? 'إجابة خاطئة!' : 'Wrong!'),
                textAlign: TextAlign.center,
                style: AppFonts.of(
                  isArabic: isArabic,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
              if (!isCorrect && correctAnswerText != null) ...[
                const SizedBox(height: 10),
                Text(
                  correctAnswerText,
                  textAlign: TextAlign.center,
                  style: AppFonts.body(isArabic: isArabic, fontSize: 14),
                ),
              ],
              if (subtitle != null) ...[
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: AppFonts.body(isArabic: isArabic, fontSize: 14),
                ),
              ],
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  if (!context.mounted) return;
                  onNext();
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: BorderSide(
                      color: AppColors.cyan.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                child: Text(
                  nextLabel,
                  style: AppFonts.of(
                    isArabic: isArabic,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.aqua,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
