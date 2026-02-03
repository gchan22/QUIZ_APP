import 'package:flutter/material.dart';
import 'package:quiz_app/model/quiz_question.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key, required this.onSelectedAnswer, required this.questions});

  final void Function(String answer) onSelectedAnswer;
  final List<QuizQuestion> questions;

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int questionIndex = 0;

  void answerQuestion(String answer) {
    setState(() {
      widget.onSelectedAnswer(answer);
      questionIndex++;
    });
  }

  @override
  Widget build(context) {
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
              Text('Question ${questionIndex + 1}'),
              
              Text(
                widget.questions[questionIndex].text,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              for (String ans in List.of(widget.questions[questionIndex].answers)..shuffle()) ...[
                SizedBox(
                  width: 300,
                  child: ElevatedButton(
                    onPressed: () {
                      answerQuestion(ans);
                    },
                    child: Text(ans, textAlign: TextAlign.center),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
