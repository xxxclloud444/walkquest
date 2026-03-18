import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../models/user.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("WalkQuest Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(labelText: "Username"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Login"),
              onPressed: () {
                User user = User(username: controller.text);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeScreen(user: user),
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