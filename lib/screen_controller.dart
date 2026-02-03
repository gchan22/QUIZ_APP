import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/model/quiz_question.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/result/results.dart';
import 'package:quiz_app/start_screen.dart';

enum Screen { start, question, results }

//late will eventually have value by time used
late Screen currScreen;

class ScreenController extends StatefulWidget {
  ScreenController({required Screen nextScreen, super.key}) {
    currScreen = nextScreen;
  }

  @override
  State<ScreenController> createState() => _ScreenControllerState();
}

class _ScreenControllerState extends State<ScreenController> {
  List<String> selectedAnswers = [];
  List<QuizQuestion> shuffledQuestions = List.of(questions)..shuffle();

  void switchScreen() {
    setState(() {
      if (currScreen == Screen.start) {
        shuffledQuestions = List.of(questions)..shuffle();
        currScreen = Screen.question;
      }
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == questions.length) {
      setState(() {
        currScreen = Screen.results;
      });
    }
  }

  void restartAgain() {
    setState(() {
      selectedAnswers = [];
      currScreen = Screen.start;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currScreen == Screen.start) {
      currScreen = Screen.question; // prepare for next screen
      return StartScreen(switchScreen);
    } 
    else if (currScreen == Screen.question) {
      return QuestionScreen(
        onSelectedAnswer: chooseAnswer,
        questions: shuffledQuestions,
      );
    }
    if (currScreen == Screen.results) {
      return Results(
        chosenAnswers: selectedAnswers,
        startAgain: restartAgain,
        questions: shuffledQuestions,
      );
    }
    return const Placeholder();
  }
}
