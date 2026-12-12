import 'package:flutter/material.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

enum AppScreen{welcome,question,result}

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<StatefulWidget> createState() => _QuizAppState();

}

class _QuizAppState extends State<QuizApp>{
  AppScreen currentScreen = AppScreen.welcome;
  int currentQuestionIndex = 0;

  void onStartPressed() {
    // todo: Navigate to the question screenz
    setState(() {
      currentQuestionIndex = 0;
      currentScreen = AppScreen.question;
    });
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    final question = widget.quizService.quiz.questions[currentQuestionIndex];
    widget.quizService.setPlayerAnswer(question.id,answer);

    setState(() {
      if (currentQuestionIndex < widget.quizService.quiz.questions.length - 1) {
        currentQuestionIndex++;
      } else {
        currentScreen = AppScreen.result;
      }
    });
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen
    widget.quizService.resetAnswers();
    setState(() {
      currentQuestionIndex =0;
      currentScreen = AppScreen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quiz = widget.quizService.quiz;

    Widget screen;
    switch(currentScreen){
      case AppScreen.welcome:
      screen = WelcomeScreen(title: quiz.title, onStartPresssed: onStartPressed);
      case AppScreen.question:
        screen = QuestionScreen(question: quiz.questions[currentQuestionIndex],onAnswerSelected: onAnswerSelected);
      case AppScreen.result:
        screen = ResultScreen(score: widget.quizService.score,total: quiz.questions.length,onReStartPressed: onReStartPressed);
    }
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: screen
          ),
        ),
      );
  }
}
