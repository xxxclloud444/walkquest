import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/game_service.dart';

class WalkScreen extends StatefulWidget {
  final User user;

  WalkScreen({required this.user});

  @override
  _WalkScreenState createState() => _WalkScreenState();
}

class _WalkScreenState extends State<WalkScreen> {
  String selected = "walk";
  TextEditingController distanceController = TextEditingController();
  GameService gameService = GameService();

  void calculate() {
    double distance = double.tryParse(distanceController.text) ?? 0;

    int score = gameService.calculateScore(selected, distance);
    int territory = gameService.calculateTerritory(distance);

    setState(() {
      widget.user.score += score;
      widget.user.territory += territory;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Move")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButton<String>(
              value: selected,
              items: [
                DropdownMenuItem(value: "walk", child: Text("Walk")),
                DropdownMenuItem(value: "bike", child: Text("Bike")),
                DropdownMenuItem(value: "car", child: Text("Car")),
              ],
              onChanged: (value) {
                setState(() {
                  selected = value!;
                });
              },
            ),
            TextField(
              controller: distanceController,
              decoration: InputDecoration(labelText: "Distance (km)"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Calculate"),
              onPressed: calculate,
            ),
            SizedBox(height: 20),
            Text("Score: ${widget.user.score}"),
            Text("Territory: ${widget.user.territory}"),
          ],
        ),
      ),
    );
  }
}