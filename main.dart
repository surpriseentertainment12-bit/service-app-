import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = "0";

  buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        output = "0";
      } else if (value == "=") {
        output = _calculate(output);
      } else {
        if (output == "0") output = "";
        output += value;
      }
    });
  }

  String _calculate(String expr) {
    try {
      final result = double.parse(expr.replaceAll("x", "*"));
      return result.toString();
    } catch (e) {
      return "Error";
    }
  }

  Widget buildButton(String label) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => buttonPressed(label),
        child: Text(label, style: const TextStyle(fontSize: 24)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(output, style: const TextStyle(fontSize: 48)),
            ),
          ),
          Row(children: [buildButton("7"), buildButton("8"), buildButton("9")]),
          Row(children: [buildButton("4"), buildButton("5"), buildButton("6")]),
          Row(children: [buildButton("1"), buildButton("2"), buildButton("3")]),
          Row(children: [buildButton("0"), buildButton("C"), buildButton("=")]),
        ],
      ),
    );
  }
}
