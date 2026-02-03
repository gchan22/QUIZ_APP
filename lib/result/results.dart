import 'package:flutter/material.dart';
import 'package:quiz_app/model/quiz_question.dart';

class Results extends StatelessWidget {
  const Results({
    super.key,
    required this.chosenAnswers,
    required this.questions,
    required this.startAgain,
  });

  final List<String> chosenAnswers;
  final List<QuizQuestion> questions;
  final void Function() startAgain;

  @override
  Widget build(BuildContext context) {
    int correctAnswers = 0;
    for (int i = 0; i < chosenAnswers.length; i++) {
      if (chosenAnswers[i] == questions[i].correctAnswer) {
        correctAnswers++;
      }
    }
    return Scaffold(
      body: Container(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                "You answered $correctAnswers out of ${questions.length} questions correctly!",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              SizedBox(width: 500, child: questionsSummary()),

              const SizedBox(height: 50),
              OutlinedButton.icon(
                onPressed: startAgain,
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
                icon: const Icon(Icons.restart_alt_outlined),
                label: const Text('Restart Quiz'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget questionsSummary() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        for (int i = 0; i < chosenAnswers.length; i++)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (chosenAnswers[i] == questions[i].correctAnswer)
                Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                  ),
                  child: Center(
                    child: Text(
                      (i + 1).toString(),
                      style: const TextStyle(
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                  ),
                )
              else
                Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromARGB(255, 255, 0, 0),
                  ),
                  child: Center(
                    child: Text(
                      (i + 1).toString(),
                      style: const TextStyle(
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      questions[i].text,
                      style: const TextStyle(fontSize: 16, color: Colors.white),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 3),
                    summaryItem(i),
                    const SizedBox(height: 3),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget summaryItem(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          chosenAnswers[index],
          style: const TextStyle(
            fontSize: 14,
            color: Color.fromARGB(255, 116, 113, 113),
          ),
          textAlign: TextAlign.start,
        ),
        Text(
          questions[index].correctAnswer,
          style: const TextStyle(
            fontSize: 14,
            color: Color.fromARGB(255, 7, 136, 26),
          ),
          textAlign: TextAlign.start,
        ),
      ],
    );
  }
}
