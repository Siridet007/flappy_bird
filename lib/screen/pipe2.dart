import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_bird/screen/bird.dart';
import 'package:flutter/material.dart';

import 'flappy_game.dart';

class PipePair extends PositionComponent
    with HasGameRef<FlappyGame>, CollisionCallbacks {
  static double speed = 150;
  static double gapHeight = 120;
  final double centerY;
  bool passed = false;

  PipePair(this.centerY);
  @override
  Future<void> onLoad() async {
    {
      position = Vector2(gameRef.size.x + 50, 0);

      final topHeight = centerY - gapHeight / 2;
      final bottomY = centerY + gapHeight / 2;

      add(
        Pipe(
          position: Vector2(0, topHeight),
          size: Vector2(50, topHeight),
          isTop: true,
        ),
      );

      add(
        Pipe(
          position: Vector2(0, bottomY),
          size: Vector2(50, gameRef.size.y - bottomY),
          isTop: true,
        ),
      );
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (gameRef.isGameOver) return;

    position.x -= speed * dt;

    if (!passed && position.x + size.x < gameRef.bird.position.x) {
      passed = true;
      gameRef.increaseScore();
    }

    if (position.x < -50) {
      removeFromParent();
    }
  }
}

class Pipe extends RectangleComponent
    with CollisionCallbacks, HasGameRef<FlappyGame> {
  final bool isTop;

  Pipe({
    required Vector2 position,
    required Vector2 size,
    required this.isTop,
  }) : super(position: position, size: size);

  @override
  Future<void> onLoad() async {
    paint = Paint()..color = Colors.green;
    add(RectangleHitbox());
  }

  @override
  void onCollisionStart(
      Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is Bird) {
      gameRef.gameOver();
    }
    super.onCollisionStart(intersectionPoints, other);
  }
}
