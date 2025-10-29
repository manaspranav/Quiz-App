import 'package:flutter/material.dart';
import 'package:adv_basics/startscreen.dart';
import 'package:adv_basics/questions_screen.dart';
import 'package:adv_basics/data/question_answer_data.dart';
import 'package:adv_basics/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> _storeAnswers = [];
  var activeScreen = 'starting-page';
  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void onchoseAnswers(String answers) {
    _storeAnswers.add(answers);
    if (_storeAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  void onRestart() {
    _storeAnswers = [];
   setState(() {
      activeScreen='starting-page';
   });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(switchScreen);
    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onClickAnswer: onchoseAnswers);
    }
    if (activeScreen == 'result-screen') {
      screenWidget = ResultScreen(selectedAnswers: _storeAnswers,restart: onRestart,);
    }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 0, 120, 215),
                Color.fromARGB(255, 0, 173, 239),
              ],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
