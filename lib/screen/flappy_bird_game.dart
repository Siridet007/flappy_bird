import 'dart:async';

import 'package:flutter/material.dart';

class FlappyBirdGame extends StatefulWidget {
  const FlappyBirdGame({super.key});

  @override
  State<FlappyBirdGame> createState() => _FlappyBirdGameState();
}

class _FlappyBirdGameState extends State<FlappyBirdGame> {
  double birdY = 0;
  double time = 0;
  double height = 0;
  double gravity = -4.9;
  double velocity = 3.5;

  double pipeX = 1;
  double pipeGap = 0.3;

  bool gameStarted = false;
  Timer? gameTimer;

  void startGame() {
    gameStarted = true;
    time = 0;
    height = birdY;

    gameTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      time += 0.05;
      double newHeight = gravity * time * time + velocity * time;

      setState(() {
        birdY = height - newHeight;
        pipeX -= 0.05;
      });

      if (pipeX < -1.5) {
        pipeX = 1.5;
      }

      if (birdY > 1 || birdY < -1) {
        endGame();
      }
    });
  }

  void jump() {
    setState(() {
      time = 0;
      height = birdY;
    });
  }

  void endGame() {
    gameTimer!.cancel();
    gameStarted = false;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Game Over"),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                birdY = 0;
                pipeX = 1;
              });
              Navigator.of(context).pop();
            },
            child: const Text('Restart'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (gameStarted) {
          jump();
        } else {
          startGame();
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              color: Colors.blue,
            ),
            Align(
              alignment: Alignment(0, birdY),
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Colors.yellow,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Align(
              alignment: Alignment(pipeX, -1),
              child: Container(
                width: 60,
                height: 200,
                color: Colors.green,
              ),
            ),
            Align(
              alignment: Alignment(pipeX, 1),
              child: Container(
                width: 60,
                height: 200,
                color: Colors.green,
              ),
            ),
            if (!gameStarted)
              const Center(
                child: Text(
                  "TAP TO PLAY",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}
