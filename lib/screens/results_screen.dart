import 'package:flutter/material.dart';
import 'package:traffic_rules/data/question_data.dart';
import 'package:traffic_rules/models/summary_item.dart';
import 'package:traffic_rules/widgets/action_buttons_style.dart';
import 'package:traffic_rules/widgets/hadding_text.dart';
import 'package:traffic_rules/widgets/padded_container.dart';
import 'package:traffic_rules/widgets/result_question.dart';

class ResultsScreen extends StatelessWidget {
  final void Function() onTestRestarted;
  final List<String> userAnswers;
  const ResultsScreen({
    super.key,
    required this.onTestRestarted,
    required this.userAnswers,
  });

  List<SummaryItem> get summaryItems {
    final List<SummaryItem> summaryItems = [];

    for (var i = 0; i < questions.length; i++) {
      var question = questions[i];
      summaryItems.add(
        SummaryItem(
          questionText: question.text,
          correctAnswer: question.correctAnswer,
          userAnswer: userAnswers[i],
          queestionIndex: i + 1,
        ),
      );
    }

    return summaryItems;
  }

  @override
  Widget build(BuildContext context) {
    final totalQuestions = questions.length;
    final correctAnswers = summaryItems
        .where((item) => item.userAnswer == item.correctAnswer)
        .length;

    return PaddedContainer(
      child: Column(
        children: [
          HaddingText('Результат'),
          SizedBox(height: 30),
          Text(
            '$correctAnswers из $totalQuestions',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          SizedBox(height: 30),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: summaryItems.map((item) {
                  return ResultQuestion(
                    index: item.queestionIndex,
                    questionText: item.questionText,
                    correctAnswer: item.correctAnswer,
                    userAnswer: item.userAnswer,
                  );
                }).toList(),
              ),
            ),
          ),
          SizedBox(height: 20),
          ActionButtonsStyle(
            onPressed: onTestRestarted,
            child: Text(
              'Пройти тест заново',
              style: TextStyle(color: Colors.white),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
