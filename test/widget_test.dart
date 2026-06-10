import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:deepsea_quiz/main.dart';
import 'package:deepsea_quiz/pages/quiz2_reef_page.dart';

void main() {
  testWidgets('Language selection screen shows both language buttons',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DeepSeaQuizApp());

    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('العربية'), findsOneWidget);
  });

  testWidgets('English flow navigates into quiz 1 and shows result dialog',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DeepSeaQuizApp());

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Start Quiz'), findsOneWidget);

    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1'), findsOneWidget);

    // Question 1: "Not From The Deep Sea" is the correct answer.
    await tester.tap(find.text('Not From The Deep Sea'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2'), findsOneWidget);
  });

  testWidgets('Quiz 2 wrong answer reveals the correct one',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Quiz2ReefPage(language: 'en', quiz1Score: 5),
    ));

    await tester.tap(find.text('Pacific Reefs'));
    await tester.pumpAndSettle();
    expect(find.text('Wrong!'), findsOneWidget);
    expect(find.text('Correct answer: Red Sea Reefs'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Quiz 2 - Question 2'), findsOneWidget);
  });
}
