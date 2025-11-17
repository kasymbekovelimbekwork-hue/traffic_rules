import 'package:flutter/material.dart';
import 'package:traffic_rules/widgets/question_number.dart';

class ResultQuestion extends StatelessWidget {
  const ResultQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        QuestionNumber(
          child: Text(
            '10',
            style: TextStyle(
              color: Colors.deepPurple.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Text('Разрешается ли исполбзоваяние телефона за рулем?'),
        ),
      ],
    );
  }
}
