import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  int _result = 0;
  final TextEditingController _firstNumberController = TextEditingController();
  final TextEditingController _secondNumberController = TextEditingController();
  void _add() {
    setState(() {
      _result = int.parse(_firstNumberController.text) + int.parse(_secondNumberController.text);
    });
  }
  void _subtract() {
    setState(() {
      _result = int.parse(_firstNumberController.text) - int.parse(_secondNumberController.text);
    });
  }
  void _multiply() {
    setState(() {
      _result = int.parse(_firstNumberController.text) * int.parse(_secondNumberController.text);
    });
  }
  void _divide() {
  setState(() {
    int second = int.parse(_secondNumberController.text);
    if (second == 0) {
      _result = 0;
    } else {
      _result = int.parse(_firstNumberController.text) ~/ second;
    }
  });
}
  @override
  void dispose() {
    _firstNumberController.dispose();
    _secondNumberController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return  Column(
      children:[
        // calculator display
        SizedBox(height: 20),
        DisplayOne(hint: "Enter first Number",
        controller: _firstNumberController,
        ),

        SizedBox(height: 20),
        DisplayOne(hint: "Enter second Number",
        controller: _secondNumberController,
        ),
        SizedBox(height: 20),
        Text(
          "$_result",
          style: TextStyle(
            color: Colors.white,
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
        Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:[
            FloatingActionButton(onPressed: _add,
            child: const Icon(Icons.add),),
            FloatingActionButton(onPressed: _subtract,
            child: const Icon(Icons.remove),),
            FloatingActionButton(onPressed: _multiply,
            child: const Icon(Icons.close),),
            FloatingActionButton(onPressed: _divide,
            child: const Icon(CupertinoIcons.divide),),
          ]
        )
        // expand
        // buttoons for calculator
      ]
    );
  }
}

class DisplayOne extends StatelessWidget {
  final String? hint;
  
  final TextEditingController controller;
  const DisplayOne({super.key, this.hint, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
  controller: controller,
  style: const TextStyle(color: Colors.white),
  keyboardType: TextInputType.number,
  decoration: InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: Colors.white),

    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white),
      borderRadius: BorderRadius.circular(10),
    ),

    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white, width: 2),
      borderRadius: BorderRadius.circular(10),
    ),
  ),
);
  }
}