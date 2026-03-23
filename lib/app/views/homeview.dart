import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Container(
        color: Colors.deepOrange,
        child: Center(
          child: Text(
            "Hello World",
            style: TextStyle(
              fontSize: 24,
              backgroundColor: Colors.white,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
