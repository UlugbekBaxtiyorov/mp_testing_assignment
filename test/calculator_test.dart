import 'package:flutter_test/flutter_test.dart';
import 'package:mp_testing/calculator.dart';

void main() {
  group('Calculator.add', () {
    late Calculator calculator;

    setUp(() {
      // arrange
      calculator = Calculator();
    });

    test('adds two positive numbers', () {
      // act
      final result = calculator.add(2, 3);

      // assert
      expect(result, 5);
    });

    test('adds positive and negative numbers', () {
      final result = calculator.add(5, -2);
      expect(result, 3);
    });

    test('adds two negative numbers', () {
      final result = calculator.add(-4, -6);
      expect(result, -10);
    });

    test('adds zero and a number', () {
      final result = calculator.add(0, 7);
      expect(result, 7);
    });

    test('adds large numbers', () {
      final result = calculator.add(1000000, 2000000);
      expect(result, 3000000);
    });
  });
}
