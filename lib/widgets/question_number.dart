import 'package:flutter/material.dart';

class QuestionNumber extends StatelessWidget {
  final Widget child;
  const QuestionNumber({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }
}
