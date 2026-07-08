import 'package:flutter/material.dart';
import 'package:flame/extensions.dart'; // لكي يتعرف على Vector2 إذا استخدمته

class Infocity {

  Widget screenInfoCite_Map({
    required BuildContext context,
    required int lX,
    required int lY,
    required VoidCallback onBackPressed,
    required List<VoidCallback> bottomMenuActions,
  }) {
    // 👈 التغيير الجوهري هنا: استبدال Scaffold بـ Material شفاف لمنع حجب اللمس
    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        child: Stack(
          children: [

            // 1. الـ AppBar العلوي (الموارد + الصورة الشخصية المربعة)
            Positioned(
              top: 10, left: 10, right: 10,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => print("الملف الشخصي"),
                    child: Container(
                      width: 50, height: 50,
                      color: Colors.grey[800],
                      child: const Icon(Icons.person, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 50,
                      color: Colors.black54,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          Text("مورد 1", style: TextStyle(color: Colors.white)),
                          Text("مورد 2", style: TextStyle(color: Colors.white)),
                          Text("مورد 3", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. الإحداثيات X, Y (في المنتصف فوق البار السفلي)
            Positioned(
              bottom: 120, left: 0, right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.black,
                  child: Text('X: $lX , Y: $lY', style: const TextStyle(color: Colors.amber)),
                ),
              ),
            ),

            // 3. زر إيموجي الرجوع الطافي (يسار فوق البار السفلي)
            Positioned(
              bottom: 110, left: 20,
              child: Opacity(
                opacity: 0.5,
                child: IconButton(
                  icon: const Text('🔙', style: TextStyle(fontSize: 24)),
                  onPressed: onBackPressed,
                ),
              ),
            ),

            // 4. البار السفلي (5 أزرار)
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Container(
                height: 80,
                color: Colors.grey[900],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(icon: const Icon(Icons.gavel, color: Colors.amber), onPressed: bottomMenuActions[0]),
                    IconButton(icon: const Icon(Icons.shield, color: Colors.amber), onPressed: bottomMenuActions[1]),
                    IconButton(icon: const Icon(Icons.group, color: Colors.amber), onPressed: bottomMenuActions[2]),
                    IconButton(icon: const Icon(Icons.star, color: Colors.amber), onPressed: bottomMenuActions[3]),
                    IconButton(icon: const Icon(Icons.settings, color: Colors.amber), onPressed: bottomMenuActions[4]),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}




class CastleMenuWidget {

  // 👈 الميثود الأساسية التي تبني القائمة الطافية
  Widget buildCastleMenu({
    required BuildContext context,
    required dynamic game, // مررنا dynamic أو كلاس اللعبة لكي يتحكم بالـ overlays
    required Offset screenPos, // نمرر موقع القلعة على الشاشة محسوباً جاهزاً
  }) {
    return Stack(
      children: [
        Positioned(
          // نستخدم الإحداثيات الممررة لتحديد مكان الأزرار في الهواء فوق القلعة
          top: screenPos.dy - 60,
          left: screenPos.dx - 40,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. زر الهجوم ⚔️
              _buildRoundButton(Icons.gps_fixed, Colors.red, () {
                print("أمر الهجوم على القلعة!");
                game.overlays.remove('CastleMenu');
              }),
              const SizedBox(width: 8),

              // 2. زر التجسس 👁️
              _buildRoundButton(Icons.visibility, Colors.blue, () {
                print("بدء عملية التجسس!");
                game.overlays.remove('CastleMenu');
              }),
              const SizedBox(width: 8),

              // 3. زر التفاصيل ℹ️
              _buildRoundButton(Icons.info_outline, Colors.amber, () {
                print("فتح تفاصيل المبنى!");
                game.overlays.remove('CastleMenu');
              }),
            ],
          ),
        ),
      ],
    );
  }

  // 👈 الميثود المساعدة الخاصة بتصميم الزر الدائري (تم نقلها هنا لتنظيف كود الـ main)
  Widget _buildRoundButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.85),
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 35),
      ),
    );
  }
}