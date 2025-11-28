import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:mp_testing/main.dart'; // MyApp

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Sign-in flow navigates to home screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final emailField = find.byKey(const Key('emailField'));
    final passwordField = find.byKey(const Key('passwordField'));
    final signInButton = find.byKey(const Key('submitButton'));

    // Fill email and password
    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, 'password123');

    // Tap sign-in
    await tester.tap(signInButton);
    await tester.pumpAndSettle(); // wait for navigation

    // Assert home screen is loaded
    expect(find.byKey(const Key('homeScreen')), findsOneWidget);
  });
}
