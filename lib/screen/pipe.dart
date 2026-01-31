import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'flappy_game.dart';

class Pipe extends PositionComponent with HasGameRef<FlappyGame> {
  static double speed = 200;
  final double gapY;

  bool scored = false;

  Pipe({required this.gapY});

  @override
  Future<void> onLoad() async {
    size = Vector2(60, 400);
    position = Vector2(gameRef.size.x, gapY - size.y);

    add(
      RectangleHitbox(),
    );
  }

  @override
  void update(double dt) {
    if (gameRef.isGameOver) return;

    position.x -= speed * dt;

    if (!scored && position.x + size.x < gameRef.bird.position.x) {
      scored = true;
      gameRef.increaseScore();
    }

    if (position.x < -size.x) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = Colors.green;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      paint,
    );
  }
}
