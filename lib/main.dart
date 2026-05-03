 import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() => runApp(const ScientificCalculator());

class ScientificCalculator extends StatelessWidget {
  const ScientificCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String equation = "0";
  String result = "0";

  // Butonlara basıldığında çalışan fonksiyon
  void onButtonPressed(String text) {
    setState(() {
      if (text == "C") {
        equation = "0";
        result = "0";
      } else if (text == "⌫") {
        equation = equation.length > 1 ? equation.substring(0, equation.length - 1) : "0";
      } else if (text == "=") {
        try {
          String finalEquation = equation.replaceAll('×', '*').replaceAll('÷', '/');
          Parser p = Parser();
          Expression exp = p.parse(finalEquation);
          ContextModel cm = ContextModel();
          double eval = exp.evaluate(EvaluationType.REAL, cm);
          result = eval.toString();
        } catch (e) {
          result = "Hata";
        }
      } else {
        equation == "0" ? equation = text : equation += text;
      }
    });
  }

  // Buton Tasarımı
  Widget calcButton(String text, Color color, {double widthFactor = 1}) {
    return Expanded(
      flex: widthFactor.toInt(),
      child: Container(
        margin: const EdgeInsets.all(2),
        height: 70,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          onPressed: () => onButtonPressed(text),
          child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // GÖSTERGE ALANI (Ekran Resmi 2026-05-03 10.12.56.jpg'deki üst kısım)
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(equation, style: const TextStyle(fontSize: 24, color: Colors.white70)),
                  const SizedBox(height: 10),
                  Text(result, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ),
          ),
          // BUTONLAR (Ekran Resmi 2026-05-03 10.12.56.jpg'deki dizilim)
          Column(children: [
            Row(children: [
              calcButton("sin(", Colors.blueGrey.shade700),
              calcButton("cos(", Colors.blueGrey.shade700),
              calcButton("tan(", Colors.blueGrey.shade700),
              calcButton("log(", Colors.blueGrey.shade700),
            ]),
            Row(children: [
              calcButton("sqrt(", Colors.blueGrey.shade700),
              calcButton("^", Colors.blueGrey.shade700),
              calcButton("(", Colors.blueGrey.shade700),
              calcButton(")", Colors.blueGrey.shade700),
            ]),
            Row(children: [
              calcButton("7", Colors.grey.shade900),
              calcButton("8", Colors.grey.shade900),
              calcButton("9", Colors.grey.shade900),
              calcButton("+", Colors.orange.shade800),
            ]),
            Row(children: [
              calcButton("4", Colors.grey.shade900),
              calcButton("5", Colors.grey.shade900),
              calcButton("6", Colors.grey.shade900),
              calcButton("×", Colors.orange.shade800),
            ]),
            Row(children: [
              calcButton("1", Colors.grey.shade900),
              calcButton("2", Colors.grey.shade900),
              calcButton("3", Colors.grey.shade900),
              calcButton("-", Colors.orange.shade800),
            ]),
            Row(children: [
              calcButton("0", Colors.grey.shade900),
              calcButton(".", Colors.grey.shade900),
              calcButton("⌫", Colors.redAccent.shade400),
              calcButton("÷", Colors.orange.shade800),
            ]),
            Row(children: [
              calcButton("C", Colors.redAccent.shade400, widthFactor: 2),
              calcButton("=", Colors.green.shade700, widthFactor: 2),
            ]),
          ]),
        ],
      ),
    );
  }
}