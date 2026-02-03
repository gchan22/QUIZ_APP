//Variables that are final cannot be reassigned a new value
//const means the value is known at compile time
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 159, 54, 177),
              Color.fromARGB(255, 249, 248, 250),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FractionallySizedBox(
                widthFactor: 0.67,
                child: Image.asset('assets/images/Start-screen.png'),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: startQuiz,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 221, 120, 239),
                ),
                label: Text(
                  'Start Quiz',
                  style: TextStyle(color: Colors.black),
                ),
                icon: Icon(
                  Icons.arrow_right_alt,
                  color: const Color.fromARGB(255, 137, 9, 160),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
