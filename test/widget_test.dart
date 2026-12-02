import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('welcome page navigates to login and registration', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EauApp());

    expect(find.text('WELCOME TO'), findsOneWidget);
    expect(find.text('EAU'), findsNWidgets(2));

    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in to continue your EAU journey.'), findsOneWidget);

    await tester.tap(find.text('Create an account'));
    await tester.pumpAndSettle();
    expect(find.text('Start your next chapter with EAU.'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);
  });

  testWidgets('registration form validates required fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EauApp());
    await tester.tap(find.widgetWithText(OutlinedButton, 'Create an account'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your full name'), findsOneWidget);
    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Password must be at least 8 characters'), findsOneWidget);
  });
}
