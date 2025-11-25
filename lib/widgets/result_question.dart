import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:traffic_rules/widgets/question_number.dart';

class ResultQuestion extends StatelessWidget {
  final int index;
  const ResultQuestion({required this.index, super.key});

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
                color: Colors.deepPurple.shade700,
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
                  'Разрешается ли использоваяние во время движения?',
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Разрешается',
                  style: GoogleFonts.ubuntu(
                    color: Colors.redAccent.shade400,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Разрешается только при использовании устройства не требующего использования рук',
                  style: GoogleFonts.ubuntu(
                    color: Colors.lightGreenAccent.shade400,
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
