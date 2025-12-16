import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:traffic_rules/widgets/question_number.dart';

class ResultQuestion extends StatelessWidget {
  final int index;
  final String questionText;
  final String correctAnswer;
  final String userAnswer;

  const ResultQuestion({
    required this.index,
    super.key,
    required this.questionText,
    required this.correctAnswer,
   required this.userAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionNumber(
            child: Text(
              index.toString(),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  questionText,
                  style: GoogleFonts.montserrat(
                    color: Colors.grey.shade900,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'Ваш ответ:',
                  style: GoogleFonts.ubuntu(
                    color: Colors.grey.shade900,
                    height: 1.2,
                    fontWeight: FontWeight.bold
                  ),
                ),
                Text(
                  userAnswer,
                  style: GoogleFonts.ubuntu(
                    color: Colors.redAccent.shade400,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Правильный ответ:',
                  style: GoogleFonts.ubuntu(
                    color: Colors.grey.shade900,
                    height: 1.2,
                    fontWeight: FontWeight.bold
                  ),
                ),
                Text(
                  correctAnswer,
                  style: GoogleFonts.ubuntu(
                    color: Colors.green.shade800,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
