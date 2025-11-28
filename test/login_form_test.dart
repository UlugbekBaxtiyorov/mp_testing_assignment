import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mp_testing/login_screen.dart';

void main() {
  testWidgets('Login validation behavior', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginScreen(),
      ),
    );

    final emailField = find.byKey(const Key('emailField'));
    final passwordField = find.byKey(const Key('passwordField'));
    final submitButton = find.byKey(const Key('submitButton'));

    
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Email required'), findsOneWidget);
    expect(find.text('Password required'), findsOneWidget);

    
    await tester.enterText(emailField, 'invalid-email');
    await tester.enterText(passwordField, '123456');
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Invalid email'), findsOneWidget);

    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, '123456');
    await tester.pump(); // re-validate

    final elevatedButton =
        tester.widget<ElevatedButton>(submitButton);
    expect(elevatedButton.onPressed, isNotNull);
  });
}
