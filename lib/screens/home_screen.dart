import 'package:flutter/material.dart';
import 'walk_screen.dart';
import '../models/user.dart';

class HomeScreen extends StatelessWidget {
  final User user;

  HomeScreen({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome ${user.username}")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Score: ${user.score}"),
            Text("Territory: ${user.territory}"),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Start Walking"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WalkScreen(user: user),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}