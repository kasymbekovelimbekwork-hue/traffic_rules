import 'package:flutter/material.dart';
import 'package:traffic_rules/data/question_data.dart';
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
  var currentScreen = 'home';
  int currentQuestionIndex = 0;

  void startTest() {
    setState(() {
      currentScreen = 'question';
    });
  }

  void answerQuestion() {
    setState(() {
      currentScreen = 'results';
    });
  }

  void testRextart() {
    setState(() {
      currentScreen = 'home';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;
    if (currentScreen == 'question') {
      screen = QuestionScreen(
        onAnswered: answerQuestion,
        currentQueastion: question[currentQuestionIndex],
        questionIndex: currentQuestionIndex + 1,
        totalQuestions: 5,
      );
    } else if (currentScreen == 'results') {
      screen = ResultsScreen(onTestRestarted: testRextart);
    } else {
      screen = HomeScreen(onTestStarted: startTest);
    }

    return MaterialApp(
      home: Scaffold(body: DecoratedContainerWidget(child: screen)),
    );
  }
}
