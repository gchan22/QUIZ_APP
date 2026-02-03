class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  final String text;
  final List<String> answers;

  //correct answer is always answers[0]
  String getCorrectAnswer(){
    return answers[0];
  }

  String get correctAnswer{
    return answers[0];
    //String get correctAnswer => answers[0]; 
  } 
}
