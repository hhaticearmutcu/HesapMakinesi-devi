import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Scientific Calculator',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String expression = '';
  String result = '0';

  void onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        expression = '';
        result = '0';
      } else if (value == '⌫') {
        if (expression.isNotEmpty) {
          expression = expression.substring(0, expression.length - 1);
        }
      } else if (value == '=') {
        calculateResult();
      } else {
        expression += value;
      }
    });
  }

  void calculateResult() {
    try {
      String finalExpression = expression;

      finalExpression = finalExpression.replaceAll('×', '*');
      finalExpression = finalExpression.replaceAll('÷', '/');

      Parser parser = Parser();
      Expression exp = parser.parse(finalExpression);

      ContextModel contextModel = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, contextModel);

      result = eval.toString();

      if (result.endsWith('.0')) {
        result = result.substring(0, result.length - 2);
      }
    } catch (e) {
      result = 'Error';
    }
  }

  Color getButtonColor(String text) {
    if (text == 'C' || text == '⌫') {
      return const Color(0xFFFF4D55);
    } else if (text == '=') {
      return const Color(0xFF4CAF50);
    } else if (text == '+' ||
        text == '-' ||
        text == '×' ||
        text == '÷') {
      return const Color(0xFFFF9518);
    } else if (text == 'sin(' ||
        text == 'cos(' ||
        text == 'tan(' ||
        text == 'log(' ||
        text == 'sqrt(' ||
        text == '^' ||
        text == '(' ||
        text == ')') {
      return const Color(0xFF66818B);
    } else {
      return const Color(0xFF2F2F2F);
    }
  }

  Widget buildButton(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () => onButtonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: getButtonColor(text),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
            ),
            padding: const EdgeInsets.symmetric(vertical: 18),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildButtonRow(List<String> buttons) {
    return Row(
      children: buttons.map((buttonText) {
        return buildButton(buttonText);
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomRight,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.grey,
                      width: 0.5,
                    ),
                  ),
                ),
                child: SingleChildScrollView(
                  reverse: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        expression,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 26,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        result,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    buildButtonRow(['sin(', 'cos(', 'tan(', 'log(']),
                    buildButtonRow(['sqrt(', '^', '(', ')']),
                    buildButtonRow(['7', '8', '9', '÷']),
                    buildButtonRow(['4', '5', '6', '×']),
                    buildButtonRow(['1', '2', '3', '-']),
                    buildButtonRow(['0', '.', '⌫', '+']),
                    Row(
                      children: [
                        buildButton('C', flex: 1),
                        buildButton('=', flex: 1),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}