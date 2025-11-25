import 'package:flutter/material.dart';
import 'package:traffic_rules/widgets/answer_button_widget.dart';
import 'package:traffic_rules/widgets/hadding_text.dart';
import 'package:traffic_rules/widgets/padded_container.dart';

class QuestionScreen extends StatelessWidget {
  final void Function() onAnswered;
  const QuestionScreen({required this.onAnswered,super.key});

  @override
  Widget build(BuildContext context) {
    return PaddedContainer(
      child: Column(
        children: [
          HaddingText('Вопрос 1 из 5'),
          SizedBox(height: 30),
          Expanded(
            child: Text(
              'Разрешается ли исполбзоваяние телефона за рулем?',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AnswerButtonWidget(onPressed: onAnswered, label: 'Разрешается'),
                SizedBox(height: 10),
                AnswerButtonWidget(onPressed: onAnswered, label: 'Запрещается'),
                SizedBox(height: 10),
                AnswerButtonWidget(
                  onPressed: onAnswered,
                  label:
                      'Разрешается только при использовании устройства не требующего использования рук',
                ),
                SizedBox(height: 10),
                AnswerButtonWidget(
                  onPressed: onAnswered,
                  label: 'Разрешается олько при скорости движения 20 км/ч',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
