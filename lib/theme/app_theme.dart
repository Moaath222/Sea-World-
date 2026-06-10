import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Central deep-sea palette and typography for the whole app.
class AppColors {
  AppColors._();

  // Ocean depth gradient.
  static const Color oceanTop = Color(0xFF0A0E2E);
  static const Color oceanMid = Color(0xFF0C1540);
  static const Color oceanBottom = Color(0xFF0D1B4B);
  static const Color abyss = Color(0xFF060A21);

  // Bioluminescent accents.
  static const Color teal = Color(0xFF0D9488);
  static const Color deepTeal = Color(0xFF0F766E);
  static const Color cyan = Color(0xFF22D3EE);
  static const Color aqua = Color(0xFF67E8F9);

  // Text.
  static const Color textPrimary = Color(0xFFEAF6FF);
  static const Color textSecondary = Color(0xFFA7C5E3);
  static const Color textFaint = Color(0xFF6E8BAD);
  static const Color questionText = Color(0xFF7DF9FF);
  static const Color onGradientText = Color(0xFF0A0E2E);

  // Feedback.
  static const Color correct = Color(0xFF34D399);
  static const Color wrong = Color(0xFFF87171);
  static const Color trophy = Color(0xFFFBBF24);

  static const LinearGradient oceanGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [oceanTop, oceanMid, oceanBottom],
    stops: [0.0, 0.55, 1.0],
  );

  // Bright enough that deep-navy label text stays highly readable.
  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2DD4BF), Color(0xFF22D3EE), aqua],
  );
}

/// Language-aware typography: Nunito for English, Cairo for Arabic.
/// Letter spacing is only applied to Latin text — spacing breaks the
/// joined letterforms of Arabic script.
class AppFonts {
  AppFonts._();

  static final RegExp _arabicChars = RegExp(r'[؀-ۿ]');

  static bool isArabicText(String text) => _arabicChars.hasMatch(text);

  static TextStyle of({
    required bool isArabic,
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w500,
    Color color = AppColors.textPrimary,
    double letterSpacing = 0,
    double? height,
    FontStyle? fontStyle,
    List<Shadow>? shadows,
  }) {
    final style = TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: isArabic ? 0 : letterSpacing,
      height: height,
      fontStyle: fontStyle,
      shadows: shadows,
    );
    return isArabic
        ? GoogleFonts.cairo(textStyle: style)
        : GoogleFonts.nunito(textStyle: style);
  }

  /// Picks Cairo or Nunito automatically from the script of [text].
  static TextStyle forText(
    String text, {
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w500,
    Color color = AppColors.textPrimary,
    double letterSpacing = 0,
    double? height,
    FontStyle? fontStyle,
    List<Shadow>? shadows,
  }) {
    return of(
      isArabic: isArabicText(text),
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontStyle: fontStyle,
      shadows: shadows,
    );
  }

  /// Large page/screen heading with a soft bioluminescent glow.
  static TextStyle glowTitle({
    required bool isArabic,
    double fontSize = 34,
    Color color = AppColors.textPrimary,
  }) {
    return of(
      isArabic: isArabic,
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      color: color,
      letterSpacing: 1.4,
      shadows: const [
        Shadow(color: Color(0x9922D3EE), blurRadius: 24),
        Shadow(color: Color(0x4D22D3EE), blurRadius: 48),
      ],
    );
  }

  /// Question/heading text: glowing soft cyan against the dark navy.
  static TextStyle heading({
    required bool isArabic,
    double fontSize = 22,
    Color color = AppColors.questionText,
  }) =>
      of(
        isArabic: isArabic,
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: 0.4,
        shadows: const [
          Shadow(color: Color(0x807DF9FF), blurRadius: 18),
          Shadow(color: Color(0x337DF9FF), blurRadius: 36),
        ],
      );

  static TextStyle body({
    required bool isArabic,
    double fontSize = 16,
    Color color = AppColors.textSecondary,
  }) =>
      of(
        isArabic: isArabic,
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: color,
        height: 1.5,
      );

  static TextStyle caption({required bool isArabic}) => of(
        isArabic: isArabic,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.textFaint,
        fontStyle: FontStyle.italic,
      );
}

class AppTheme {
  AppTheme._();

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.oceanTop,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.cyan,
        brightness: Brightness.dark,
        surface: AppColors.oceanMid,
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.nunitoTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
      ),
      splashColor: AppColors.cyan.withValues(alpha: 0.1),
      highlightColor: Colors.transparent,
    );
  }
}
