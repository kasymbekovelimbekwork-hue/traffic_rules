import 'package:flutter/material.dart';
import 'package:traffic_rules/widgets/answer_button_widget.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      child: Column(
        children: [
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
                AnswerButtonWidget(
                  onPressed: () {},
                  label:
                    'Разрешается',
                ),
                SizedBox(height: 10),
                AnswerButtonWidget(
                  onPressed: () {},
                  label:
                    'Запрещается',
                ),
                SizedBox(height: 10),
                AnswerButtonWidget(
                  onPressed: () {},
                  label:
                    'Разрешается только при использовании устройства не требующего использования рук',
                ),
                SizedBox(height: 10),
                AnswerButtonWidget(
                  onPressed: () {},
                  label:
                    'Разрешается олько при скорости движения 20 км/ч',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
