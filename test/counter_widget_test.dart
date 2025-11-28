import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mp_testing/main.dart'; // CounterScreen is here

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // arrange: pump initial widget
    await tester.pumpWidget(
      const MaterialApp(
        home: CounterScreen(),
      ),
    );

    // assert initial text is '0'
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // act: tap increment button
    await tester.tap(find.byTooltip('Increment'));
    await tester.pump(); // rebuild

    // assert new value '1'
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
