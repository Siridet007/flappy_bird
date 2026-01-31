import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_bird/screen/flappy_game.dart';
import 'package:flutter/material.dart';

class Bird extends SpriteAnimationComponent
    with CollisionCallbacks, HasGameRef<FlappyGame> {
  double velocity = 0;
  final double gravity = 800;
  final double jumpForce = -300;

  Bird()
      : super(
          size: Vector2(32, 32),
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    final image = await gameRef.images.load('bird.png');

    animation = SpriteAnimation.fromFrameData(
      image,
      SpriteAnimationData.sequenced(
        amount: 4, // 🔥 มี 3 เฟรม
        stepTime: 0.1, // ความเร็วกระพือปีก
        textureSize: Vector2(16, 16), // ขนาดต่อเฟรม
        loop: true,
      ),
    );
   // animation!.play();
    position = Vector2(100, gameRef.size.y / 2);
    add(CircleHitbox());
  }

  void reset() {
    velocity = 0;
    position = Vector2(100, gameRef.size.y / 2);
    angle = 0;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.isGameOver) return;

    velocity += gravity * dt;
    position.y += velocity * dt;

    angle = velocity * 0.002;

    if (position.y > gameRef.size.y - size.y / 2 || position.y < size.y / 2) {
      gameRef.gameOver();
    }
  }

  void jump() {
    if (gameRef.isGameOver) return;
    velocity = jumpForce;
    angle = -0.4;
  }

  @override
  void onCollision(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    gameRef.gameOver();
    super.onCollision(intersectionPoints, other);
  }

  /* @override
  void render(Canvas canvas) {
    canvas.drawCircle(
      Offset(size.x / 2, size.y / 2),
      size.x / 2,
      Paint()..color = Colors.yellow,
    );
  } */
}
