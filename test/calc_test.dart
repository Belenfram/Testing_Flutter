import 'package:flutter_test/flutter_test.dart';
import 'package:testing_demo/calculator.dart';

void main() {
  group('Calculator Tests', () {
    final calculator = Calculator();

    // Test 1
    test('add two numbers correctly', () {
      expect(calculator.add(2, 3), 5);
      expect(calculator.add(-1, 1), 0);
      expect(calculator.add(0, 0), 0);
    });

    // Test 2
    test('subtract two numbers correctly', () {
      expect(calculator.subtract(5, 3), 2);
      expect(calculator.subtract(10, 15), -5);
    });

    // Test 3
    test('multiply two numbers correctly', () {
      expect(calculator.multiply(4, 5), 20);
      expect(calculator.multiply(-2, 3), -6);
    });

    // Test 4
    test('divide two numbers correctly', () {
      expect(calculator.divide(10, 2), 5.0);
      expect(calculator.divide(7, 2), 3.5);
    });

    // Test 5
    test('throws error when dividing by zero', () {
      expect(() => calculator.divide(10, 0), throwsArgumentError);
    });
  });
}