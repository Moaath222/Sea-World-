import 'package:flutter/material.dart';
import 'pages/language_selection_page.dart';
import 'theme/app_theme.dart';

void main() {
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
