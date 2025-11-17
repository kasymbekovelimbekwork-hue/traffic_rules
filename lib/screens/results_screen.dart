import 'package:flutter/material.dart';
import 'package:traffic_rules/widgets/hadding_text.dart';
import 'package:traffic_rules/widgets/padded_container.dart';
import 'package:traffic_rules/widgets/result_question.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PaddedContainer(
      child: Column(
        children: [
          HaddingText('Результат'),
          SizedBox(height: 30),
          Text(
            '3 из 5',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 30),
          Expanded(child: Column(children: [ResultQuestion()])),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {},
            label: Text('Пройти тест заново'),
            icon: Icon(Icons.restart_alt_outlined),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
