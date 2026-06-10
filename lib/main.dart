import 'package:flutter/material.dart';
import 'pages/language_selection_page.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A2E5C)),
        useMaterial3: true,
      ),
      home: const LanguageSelectionPage(),
    );
  }
}
