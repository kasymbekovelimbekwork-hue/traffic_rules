import 'package:flutter/material.dart';

class HaddingText extends StatelessWidget {
  final String haddingText;
  const HaddingText(this.haddingText,{super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      haddingText,
      style: TextStyle(
        color: Colors.blueAccent,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
