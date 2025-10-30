import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/start_screen.dart';

import 'questions_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  _QuizState();

  Widget? activeScreen;

  @override
  void initState() {
    activeScreen = StartScreen(startQuiz);
    super.initState();
  }

  void startQuiz() {
    setState(() {
      activeScreen = QuestionsScreen();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 44, 112, 47),
                const Color.fromRGBO(76, 175, 80, 1),
                const Color.fromARGB(200, 139, 195, 74),
              ],
              begin: Alignment.topCenter,
              end: AlignmentGeometry.bottomCenter,
            ),
          ),
          child: Center(child: activeScreen),
        ),
      ),
    );
  }
}
