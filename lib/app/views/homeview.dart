import 'package:flutter/material.dart';
import 'package:learn/app/views/calculator.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900], // Modern dark background
      body: const SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Center(
            child: Calculator(),
          ),
        ),
      ),
    );
  }
}
