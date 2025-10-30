import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Learn Flutter the fun way!',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        SizedBox(height: 30),
        OutlinedButton.icon(
          onPressed: startQuiz,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: Colors.white),
          ),
          label: Text('Start Quiz', style: TextStyle(color: Colors.white)),
          icon: Icon(Icons.arrow_right_alt, color: Colors.white),
        ),
      ],
    );
  }
}
