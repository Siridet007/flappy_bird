import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_bird/screen/flappy_game.dart';

class Ground extends RectangleComponent
    with HasGameRef<FlappyGame>, CollisionCallbacks {
  static double speed = 150;

  Ground({
    required Vector2 position,
    required Vector2 size,
  }) : super(position: position, size: size);
}
