import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flame_tiled/flame_tiled.dart' hide Text;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide Animation, Image;
import 'package:flame/events.dart';
import 'package:realmforge/Flame/Map/InfoCity.dart';



void main() {
  runApp(
  MaterialApp(
    home: Scaffold(
      body:   GameWidget(
        game: TiledGame(),
        overlayBuilderMap: {
          'GameHUD' : (BuildContext context , TiledGame game){
            return Infocity().screenInfoCite_Map(context: context,
                lX: game.currentX,
                lY: game.currentY,
                onBackPressed:()=>print("تم الضغط على زر الرجوع 🔙") ,
                bottomMenuActions: [
                      () => print("أمر الزر 1: فتح قائمة البناء"),
                      () => print("أمر الزر 2: فتح قائمة الدفاع"),
                      () => print("أمر الزر 3: تدريب جنود"),
                      () => print("أمر الزر 4: ترقية المبنى"),
                      () => print("أمر الزر 5: فتح الأوامر/الإعدادات"),
                ],);
          } ,
          'CastleMenu' :(BuildContext context , TiledGame game){
            final Vector2 flamePos = game.camera.localToGlobal(Vector2(3200, 3200));// 1. نحسب النقطة حية
            return CastleMenuWidget().buildCastleMenu(// 2. نستدعي الكلاس الجديد ونمرر له البيانات المطلوبة
              context: context,
              game: game,
              screenPos: Offset(flamePos.x, flamePos.y), // تحويل Vector2 إلى Offset المتوافق مع فلاتر
            );
          }
        },
      ),
    ),
  )
  );
}

class TiledGame extends FlameGame with DragCallbacks {
   late TiledComponent mapComponent;
   TileLayer? maplayer ; //   متغير لتخزين طبقة واحده من الخريطه

   int currentX =0;
   int currentY =0;

   int _lastX = 0;
   int _lastY = 0;

   @override
   void update(double dt) {
     super.update(dt);

     // إذا تغيرت الإحداثيات بسبب السحب، قم بتحديث واجهة فلاتر فوراً
     if (currentX != _lastX || currentY != _lastY) {
       _lastX = currentX;
       _lastY = currentY;

       // السطر الصحيح المتوافق مع إصدارك لتحديث الواجهة برمجياً:
       overlays.remove('GameHUD');
       overlays.add('GameHUD');
     }
   }


  @override
  Future<void> onLoad() async {

    mapComponent = await TiledComponent.load('game_map.tmx', Vector2.all(32) ,
        atlasMaxX:512 , atlasMaxY: 512,ignoreFlip: true
    ); //   هذا هو الجزء المسؤول عن تحميل الخريطه
    world.add(mapComponent); // هذا هو الجزء الخاص بإضافة الخريطة للعالم
    mapComponent.tileMap.getLayer("map"); //  هذا لجلب الطبقه اسمها ماب

    camera = CameraComponent(world: world ); // هنا انشئنا الكاميره للعالم حقي
    add(camera); //   اضفنا الكاميره

    camera.viewfinder.position = Vector2(3200, 3200);  // هذا قيمة افتراضيه انا حطيته عشان يظهر القصر علطول  هذا منتصف العالم حقي
    camera.viewfinder.zoom = 1.5; // التقريب و الابعاد للكاميره كل مازاد الرقم زاد التقريب

    final castleSprite = await Sprite.load('citylevel1_7.png'); // تحميل الصوره القلعه او اي شيء
// 2. إنشاء المكون وضبط خصائصه    استدعاء الكلاس الجديد الحساس للمس
    final boodyInMap = CastleComponent(
      sprite: castleSprite,
      position: Vector2(3200, 3200),
      size: Vector2(128, 128),
    );
    world.add(boodyInMap);
    /*
    final arenaLayer = mapComponent.tileMap.getLayer<ObjectGroup>("Arena city");
    final cityObject = arenaLayer?.objects.first;
    if (cityObject != null) {
      // 👈 نحسب المنتصف عن طريق إضافة نصف العرض ونصف الارتفاع للكائن
      final centerX = cityObject.x + (cityObject.width / 2);
      final centerY = cityObject.y + (cityObject.height / 2);

      final arenaPosition = Vector2(centerX, centerY);

      // الآن ستتمركز الكاميرا في منتصف Arena city بدقة 100%
      camera.viewfinder.position = arenaPosition;
    }*/
    ui();

  }


  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    print(size);

    print("Camera Visible: ${camera.visibleWorldRect}");
  }


  @override
  void onDragUpdate(DragUpdateEvent event) { // حساس للمس و حركة الاصبع للشاشه
    super.onDragUpdate(event);
    camera.viewfinder.position -= event.localDelta;

    currentX = camera.viewfinder.position.x.toInt();
    currentY = camera.viewfinder.position.y.toInt();


  }



  void ui(){
    // camera.viewport.add(textForX_Y);  هنا تضيف الاشياء ب الشاشاه ب استعمال viewport
overlays.add("GameHUD");

  }

}





// Class for body and city in map
// كلاس مخصص للقلعة يستقبل اللمس
class CastleComponent extends SpriteComponent with TapCallbacks, HasGameRef<TiledGame> {  CastleComponent({
    required super.sprite,
    required super.position,
    required super.size,
  });

  // 👈 هذه هي الفانكشن المسؤولة عن طباعة "تم النقر" عند الضغط على القلعة
  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    game.overlays.toggle('CastleMenu');
    final screenPosition = game.camera.localToGlobal(position);
    print("تم النقر على القلعة 🏰");
  }
}