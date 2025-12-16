import 'package:flutter/material.dart';
import 'package:traffic_rules/models/question.dart';
import 'package:traffic_rules/widgets/answer_button_widget.dart';
import 'package:traffic_rules/widgets/hadding_text.dart';
import 'package:traffic_rules/widgets/padded_container.dart';

class QuestionScreen extends StatelessWidget {
  final void Function(String ansewText) onAnswered;
  final Questions currentQueastion;
  final int questionIndex;
  final int totalQuestions;
  const QuestionScreen({
    super.key,
    required this.onAnswered,
    required this.currentQueastion,
    required this.questionIndex,
    required this.totalQuestions,
  });

  List<Widget> buildAnswerButtons() {
    return currentQueastion.answers
        .map(
          (answer) => AnswerButtonWidget(
            onPressed: () => onAnswered(answer),
            label: answer,
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return PaddedContainer(
      child: Column(
        children: [
          HaddingText('Вопрос $questionIndex из $totalQuestions'),
          SizedBox(height: 30),
          Expanded(
            child: Text(
              currentQueastion.text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade900,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: buildAnswerButtons(),
            ),
          ),
        ],
      ),
    );
  }
}
