import 'package:flutter/material.dart';
import 'package:traffic_rules/screens/home_screen.dart';
import 'package:traffic_rules/screens/question_screen.dart';
import 'package:traffic_rules/screens/results_screen.dart';
import 'package:traffic_rules/widgets/decorated_container_widget.dart';

class TrafficRules extends StatefulWidget {
  const TrafficRules({super.key});

  @override
  State<TrafficRules> createState() => _TrafficRulesState();
}

class _TrafficRulesState extends State<TrafficRules> {
  var currentScreen = 'results';

  void startTest() {
    setState(() {
      currentScreen = 'question';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;
    if (currentScreen == 'question') {
      screen = QuestionScreen();
    } else if (currentScreen == 'results') {
      screen = ResultsScreen();
    } else {
      screen = HomeScreen(onTestStarted: startTest);
    }

    return MaterialApp(
      home: Scaffold(body: DecoratedContainerWidget(child: screen)),
    );
  }
}
