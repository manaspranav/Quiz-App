import 'package:adv_basics/questions_summary.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/question_answer_data.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    required this.selectedAnswers,
    required this.restart,
    super.key,
  });
  final List<String> selectedAnswers;
  final void Function() restart;
  List<Map<String, Object>> getSummaryData() {
    List<Map<String, Object>> summary = [];

    for (var i = 0; i < selectedAnswers.length; i++) {
      bool isCorrect = questions[i].answers[0] == selectedAnswers[i];
      summary.add({
        'question-index': i,
        'question': questions[i].text,
        'correct-answer': questions[i].answers[0],
        'user-answer': selectedAnswers[i],
        'is-correct': isCorrect,
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summarydata = getSummaryData();
    final numtotalquestions = questions.length;
    final numtotalcorrectanswers =
        summarydata.where((data) {
          return data['correct-answer'] == data['user-answer'];
        }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numtotalcorrectanswers out $numtotalquestions questions correctly!',
              style: GoogleFonts.roboto(
                color:const Color.fromARGB(255, 242, 249, 250),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            QuestionsSummary(getSummaryData()),
            const SizedBox(height: 30),
            TextButton.icon(
              style: TextButton.styleFrom(backgroundColor: Colors.white),
              onPressed: restart,
              icon: const Icon(Icons.restart_alt, color: Colors.black),
              label: const Text('Restart Quiz!!', textAlign: TextAlign.center,style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}
