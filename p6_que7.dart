import 'dart:io';

class Question {
  String questionText;
  List<String> options;
  int correctAnswer;

  Question(this.questionText, this.options, this.correctAnswer);
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    print('Welcome to the Quiz Game!\n');

    for (int i = 0; i < questions.length; i++) {
      var q = questions[i];
      print('Q${i + 1}: ${q.questionText}');
      for (int j = 0; j < q.options.length; j++) {
        print('${j + 1}. ${q.options[j]}');
      }

      stdout.write('Enter your answer (1-${q.options.length}): ');
      var userInput = stdin.readLineSync();
      int? answer = int.tryParse(userInput ?? '');

      if (answer != null && answer == q.correctAnswer) {
        print('Correct!\n');
        score++;
      } else {
        print(' Wrong! Correct answer: ${q.options[q.correctAnswer - 1]}\n');
      }
    }

    print('Quiz finished!');
    print('Your score: $score / ${questions.length}');
  }
}

void main() {
  var questions = [
    Question('What is the capital of Bangladesh?', ['Dhaka', 'Chittagong', 'Sylhet', 'Khulna'], 1),
    Question('Which programming language is used in Flutter?', ['Python', 'Dart', 'Java', 'C++'], 2),
    Question('Which planet is known as the Red Planet?', ['Earth', 'Mars', 'Venus', 'Jupiter'], 2),
  ];

  var quiz = Quiz(questions);
  quiz.start();
}
