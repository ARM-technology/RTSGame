import 'package:flutter/material.dart';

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