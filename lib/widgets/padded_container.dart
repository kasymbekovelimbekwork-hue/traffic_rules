import 'package:flutter/material.dart';

class PaddedContainer extends StatelessWidget {
  final Widget child;
  const PaddedContainer({required this.child,super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: double.infinity,
        child: child,
      ),
    );
  }
}
