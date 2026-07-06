// MapGame.dart
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'loadedMap.dart';
import 'viewCamera.dart'; // استيراد ملف الكاميرا الخاص بك

class MapGame extends FlameGame {
  late TiledComponent mapComponent;

  @override
  Future<void> onLoad() async {
    // 1. تحميل الخريطة وإضافتها للـ world ليفعل الـ Culling التلقائي للأداء
    mapComponent = await TiledComponent.load('game_map.tmx', Vector2.all(32));
    world.add(mapComponent);

    // 2. استخدام الكاميرا التي أنشأتها في viewCamera.dart وربطها بـ world اللعبة
    camera = GameCamera.createCamera(this);

    // 3. إضافة الـ HUD داخل الـ viewport الخاص بالكاميرا لضمان ثبات النص على الشاشة
    camera.viewport.add(CoordinateHud());

    // 4. حاسم جداً: إجبار الكاميرا على النظر إلى نقطة الصفر لتبدأ الخريطة بالظهور
    camera.viewfinder.position = Vector2.zero();
  }
}
