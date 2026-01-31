import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';

import 'bird.dart';
import 'pipe2.dart';

class FlappyGame extends FlameGame with TapDetector, HasCollisionDetection {
  late Bird bird;
  final Random random = Random();

  int score = 0;
  late TextComponent scoreText;
  late TextComponent gameOverText;

  bool isGameOver = false;

  late Timer pipeTimer;

  @override
  Future<void> onLoad() async {
    debugMode = true;
    bird = Bird();
    add(bird);

    scoreText = TextComponent(
      text: '0',
      position: Vector2(size.x / 2, 40),
      anchor: Anchor.topCenter,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 36,
          color: Color(0xFFFFFFFF),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    add(scoreText);

    gameOverText = TextComponent(
      text: 'GAME OVER\nTAP TO RESTART',
      position: size / 2,
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 28,
          color: Color(0xFFFFFFFF),
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    /* add(
      TimerComponent(
        period: 2,
        repeat: true,
        onTick: () {
          if (!isGameOver) spawnPipe();
        },
      ),
    ); */

    pipeTimer = Timer(
      2,
      onTick: () {
        if (!isGameOver) spawnPipe();
      },
      repeat: true,
    )..start();
  }

  void spawnPipe() {
    final centerY = random.nextDouble() * (size.y - 200) + 100;
    add(PipePair(centerY));
  }

  void increaseScore() {
    if (isGameOver) return;
    score++;
    scoreText.text = score.toString();
  }

  void gameOver() {
    if (isGameOver) return;

    isGameOver = true;
    pauseEngine();
    add(gameOverText);
  }

  void resetGame() {
    isGameOver = false;

    score = 0;
    scoreText.text = '0';

    bird.reset();

    children.whereType<PipePair>().forEach((pipe) {
      pipe.removeFromParent();
    });
    resumeEngine();

    gameOverText.removeFromParent();
  }

  @override
  void onTap() {
    if (isGameOver) {
      resetGame();
    } else {
      bird.jump();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isGameOver) {
      pipeTimer.update(dt);
    }
  }
}
