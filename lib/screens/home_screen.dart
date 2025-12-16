import 'package:flutter/material.dart';
import 'package:traffic_rules/widgets/action_buttons_style.dart';

class HomeScreen extends StatelessWidget {
  final void Function() onTestStarted;
  const HomeScreen({required this.onTestStarted, super.key});

  @override
  Widget build(Object context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/book.png', color: Colors.blueAccent),
          SizedBox(height: 50),
          Text(
            'Правила \n дорожного движения',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          SizedBox(height: 20),
          ActionButtonsStyle(
            onPressed: onTestStarted,
            child: Text(
              'Перейти к тесту',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
