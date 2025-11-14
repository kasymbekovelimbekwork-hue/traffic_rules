import 'package:flutter/material.dart';

class DecoratedContainerWidget extends StatelessWidget {
  final Widget child;
  const DecoratedContainerWidget({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentGeometry.topLeft,
          end: AlignmentGeometry.bottomRight,
          colors: [Colors.deepPurple.shade700, Colors.deepPurple.shade100],
        ),
      ),
      child: child,
    );
  }
}
