import 'package:flutter/material.dart';
import 'package:traffic_rules/data/question_data.dart';
import 'package:traffic_rules/models/summary.dart';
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

  List<Summary> get summaryItems {
    final List<Summary> summaryItems = [];

    for (var i =0; i < questions.length; i++) {
      
    }

  return summaryItems;
  }

  @override
  Widget build(BuildContext context) {
    return PaddedContainer(
      child: Column(
        children: [
          HaddingText('Результат'),
          SizedBox(height: 30),
          Text(
            '1 из 5',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 30),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ResultQuestion(index: 1),
                  ResultQuestion(index: 2),
                  ResultQuestion(index: 3),
                  ResultQuestion(index: 4),
                  ResultQuestion(index: 5),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: onTestRestarted,
            label: Text('Пройти тест заново'),
            icon: Icon(Icons.restart_alt_outlined),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
