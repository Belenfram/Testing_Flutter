import 'package:flutter_test/flutter_test.dart';
import 'package:testing_demo/calculator.dart';

void main() {
  group('Calculator Tests', () {
    final calculator = Calculator();

    test('suma dos números correctamente', () {
      expect(calculator.add(2, 3), 5);
      expect(calculator.add(-1, 1), 0);
      expect(calculator.add(0, 0), 0);
    });

    test('resta dos números correctamente', () {
      expect(calculator.subtract(5, 3), 2);
      expect(calculator.subtract(10, 15), -5);
    });

    test('multiplica dos números correctamente', () {
      expect(calculator.multiply(4, 5), 20);
      expect(calculator.multiply(-2, 3), -6);
    });

    test('divide dos números correctamente', () {
      expect(calculator.divide(10, 2), 5.0);
      expect(calculator.divide(7, 2), 3.5);
    });

    test('lanza error al dividir por cero', () {
      expect(() => calculator.divide(10, 0), throwsArgumentError);
    });
  });
}