import 'package:flutter/material.dart';
import 'package:adv_basics/answer_button_style.dart';
import 'package:adv_basics/data/question_answer_data.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({required this.onClickAnswer, super.key});
  final void Function(String answer) onClickAnswer;
  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestion = 0;
  void answerQuestion(String answer) {
    widget.onClickAnswer(answer);
    setState(() {
      currentQuestion++;
    });
  }

  @override
  Widget build(context) {
    final currentQuestions = questions[currentQuestion];
    return SizedBox(
      width: double.infinity,
      child: Container(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestions.text,
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(fontSize: 24, color: Colors.white),
            ),
            const SizedBox(height: 30),
            ...currentQuestions.getShuffledAnswers().map((answer) {
              return AnswerButtonStyle(
                answerText: answer,
                onTap: () {
                  answerQuestion(answer);       
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
