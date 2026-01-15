class CalculatorLogic {
  String output = "0";
  String input = "";
  double num1 = 0;
  String operand = "";

  void buttonPressed(String buttonText) {
    if (buttonText == "C") {
      input = "";
      num1 = 0;
      operand = "";
      output = "0";
    } else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "/" ||
        buttonText == "X") {
      if (operand.isEmpty) {
        num1 = double.tryParse(input.isEmpty ? output : input) ?? 0;
        operand = buttonText;
        input = "";
        output += buttonText;
      } else {
        if (input.isEmpty) {
          operand = buttonText;
          output = output.substring(0, output.length - 1) + buttonText;
        } else {
          _calculate();
          operand = buttonText;
          input = "";
          output = _formatNumber(num1) + buttonText;
        }
      }
    } else if (buttonText == ".") {
      if (!input.contains(".")) {
        input += ".";
        output += ".";
      }
    } else if (buttonText == "=") {
      if (operand.isNotEmpty && input.isNotEmpty) {
        _calculate();
        operand = "";
        input = _formatNumber(num1);
        output = input;
      }
    } else {
      if (output == "0" && buttonText != ".") {
        input = buttonText;
        output = buttonText;
      } else {
        input += buttonText;
        output += buttonText;
      }
    }
  }

  void _calculate() {
    double num2 = double.tryParse(input) ?? 0;
    switch (operand) {
      case "+":
        num1 += num2;
        break;
      case "-":
        num1 -= num2;
        break;
      case "X":
        num1 *= num2;
        break;
      case "/":
        if (num2 != 0) {
          num1 /= num2;
        }
        break;
    }
  }

  String _formatNumber(double num) {
    String str = num.toString();
    if (str.endsWith(".0")) {
      return str.substring(0, str.length - 2);
    }
    return str;
  }
}
