import 'package:flutter/material.dart';
import '../widgets/language_button.dart';
import 'placeholder_page.dart';

class LanguageSelectionPage extends StatelessWidget {
  const LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2E5C),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Welcome / اهلا بكم',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 60),
              LanguageButton(
                label: 'English',
                onTap: () => _navigate(context, 'en'),
              ),
              const SizedBox(height: 20),
              LanguageButton(
                label: 'العربية',
                onTap: () => _navigate(context, 'ar'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigate(BuildContext context, String lang) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PlaceholderPage(language: lang)),
    );
  }
}
