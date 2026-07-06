// viewCamera.dart
import 'package:flame/camera.dart';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
class GameCamera {
  static CameraComponent createCamera(FlameGame game) {
    // نحدد حجم العرض ونربطه بالكاميرا
    final camera = CameraComponent(world: game.world);
    camera.viewfinder.anchor = Anchor.topLeft;
    return camera;
  }
}