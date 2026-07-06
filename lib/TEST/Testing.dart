import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flame_tiled/flame_tiled.dart' hide Text;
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