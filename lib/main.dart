import 'package:flutter/material.dart';
import 'package:quiz_app/screen_controller.dart';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[100],
        title: Text('Quiz App'),
      ),
      body: ScreenController(nextScreen: Screen.start),
      
      
    )
  ));
}
