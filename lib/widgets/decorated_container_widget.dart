import 'package:flutter/material.dart';

class DecoratedContainerWidget extends StatelessWidget {
  final Widget child;
  const DecoratedContainerWidget({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
      ),
      child: child,
    );
  }
}
