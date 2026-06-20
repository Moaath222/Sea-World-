import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/language_selection_page.dart';
import 'theme/app_theme.dart';

void main() {
  // Fonts are bundled in assets/google_fonts/ so the app never needs
  // network access; the release build ships with zero permissions.
  GoogleFonts.config.allowRuntimeFetching = false;

  LicenseRegistry.addLicense(() async* {
    final nunito = await rootBundle.loadString('assets/google_fonts/OFL_Nunito.txt');
    yield LicenseEntryWithLineBreaks(['google_fonts/Nunito'], nunito);
    final cairo = await rootBundle.loadString('assets/google_fonts/OFL_Cairo.txt');
    yield LicenseEntryWithLineBreaks(['google_fonts/Cairo'], cairo);
  });

  runApp(const DeepSeaQuizApp());
}

class DeepSeaQuizApp extends StatelessWidget {
  const DeepSeaQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DeepSea Quiz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const LanguageSelectionPage(),
    );
  }
}
