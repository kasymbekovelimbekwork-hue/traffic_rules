import 'package:flutter/material.dart';
import 'package:traffic_rules/screens/home_screen.dart';
import 'package:traffic_rules/screens/question_screen.dart';
import 'package:traffic_rules/widgets/decorated_container_widget.dart';

class TrafficRules extends StatefulWidget {
  const TrafficRules({super.key});

  @override
  State<TrafficRules> createState() => _TrafficRulesState();
}

class _TrafficRulesState extends State<TrafficRules> {
  var currentScreen = 'home';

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
    } else {
      screen = HomeScreen(onTestStarted: startTest);
    }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Вопрос 1 из 5',
            style: TextStyle(
              color: Colors.deepPurple.shade700,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: DecoratedContainerWidget(child: screen),
      ),
    );
  }
}
