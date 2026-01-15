import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_app/calculator_logic.dart';

void main() {
  group('CalculatorLogic', () {
    late CalculatorLogic logic;

    setUp(() {
      logic = CalculatorLogic();
    });

    test('Initial state should be 0', () {
      expect(logic.output, '0');
      expect(logic.input, '');
      expect(logic.operand, '');
    });

    test('Number input updates output', () {
      logic.buttonPressed('7');
      expect(logic.output, '7');
      logic.buttonPressed('8');
      expect(logic.output, '78');
    });

    test('Addition works correctly', () {
      logic.buttonPressed('5');
      logic.buttonPressed('+');
      logic.buttonPressed('3');
      logic.buttonPressed('=');
      expect(logic.output, '8');
    });

    test('Subtraction works correctly', () {
      logic.buttonPressed('1');
      logic.buttonPressed('0');
      logic.buttonPressed('-');
      logic.buttonPressed('4');
      logic.buttonPressed('=');
      expect(logic.output, '6');
    });

    test('Multiplication works correctly', () {
      logic.buttonPressed('6');
      logic.buttonPressed('X');
      logic.buttonPressed('7');
      logic.buttonPressed('=');
      expect(logic.output, '42');
    });

    test('Division works correctly', () {
      logic.buttonPressed('2');
      logic.buttonPressed('0');
      logic.buttonPressed('/');
      logic.buttonPressed('5');
      logic.buttonPressed('=');
      expect(logic.output, '4');
    });

    test('Decimal point input works', () {
      logic.buttonPressed('5');
      logic.buttonPressed('.');
      logic.buttonPressed('5');
      expect(logic.output, '5.5');
    });

    test('Prevent multiple decimal points', () {
      logic.buttonPressed('5');
      logic.buttonPressed('.');
      logic.buttonPressed('.');
      logic.buttonPressed('5');
      expect(logic.output, '5.5');
    });

    test('Clear button resets state', () {
      logic.buttonPressed('5');
      logic.buttonPressed('+');
      logic.buttonPressed('3');
      logic.buttonPressed('C');
      expect(logic.output, '0');
      expect(logic.input, '');
      expect(logic.operand, '');
    });

    test('Full expression display', () {
      logic.buttonPressed('5');
      logic.buttonPressed('+');
      expect(logic.output, '5+');
      logic.buttonPressed('3');
      expect(logic.output, '5+3');
      logic.buttonPressed('=');
      expect(logic.output, '8');
    });

    test('Chained operations', () {
      logic.buttonPressed('5');
      logic.buttonPressed('+');
      logic.buttonPressed('5');
      logic.buttonPressed('X'); // Should calculate 5+5=10 and prepare for X
      expect(logic.output, '10X');
      logic.buttonPressed('2');
      logic.buttonPressed('=');
      expect(logic.output, '20');
    });

    test('Operator change works', () {
      logic.buttonPressed('5');
      logic.buttonPressed('+');
      logic.buttonPressed('-'); // Change + to -
      expect(logic.output, '5-');
      logic.buttonPressed('3');
      logic.buttonPressed('=');
      expect(logic.output, '2');
    });
  });
}
