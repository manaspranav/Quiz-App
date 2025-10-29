import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary(this.summaryData, {super.key});
  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Container(
        color: const Color.fromARGB(255, 0, 115, 160),
        child: SingleChildScrollView(
          child: Column(
            children:
                summaryData.map((data) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 30,
                          width: 30,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color:
                                (data['is-correct'] as bool)
                                    ? const Color.fromARGB(255, 165, 235, 134)
                                    : const Color.fromARGB(255, 229, 162, 162),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            ((data['question-index'] as int) + 1).toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data['question'] as String,
                                style: GoogleFonts.lato(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                data['user-answer'] as String,
                                style: TextStyle(
                                  color:
                                      (data['is-correct'] as bool)
                                          ? const Color.fromARGB(
                                            255,
                                            165,
                                            235,
                                            134,
                                          )
                                          : const Color.fromARGB(
                                            255,
                                            229,
                                            162,
                                            162,
                                          ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                data['correct-answer'] as String,
                                style: GoogleFonts.roboto(
                                  color: const Color.fromARGB(
                                    255,
                                    165,
                                    235,
                                    134,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }
}
