import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final void Function() onTestStarted; 
  const HomeScreen({required this.onTestStarted,super.key});

  @override
  Widget build(Object context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/book.png', color: Colors.white),
          SizedBox(height: 50),
          Text(
            'Правила \n дорожного движения',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: onTestStarted,
            label: Text('Перейти к тесту'),
            icon: Icon(Icons.arrow_circle_right_outlined, size: 24),
            iconAlignment: IconAlignment.end,
          ),
        ],
      ),
    );
  }
}
