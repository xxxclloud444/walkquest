import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(WalkQuestApp());
}

class WalkQuestApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WalkQuest',
      theme: ThemeData(primarySwatch: Colors.green),
      home: LoginScreen(),
    );
  }
}