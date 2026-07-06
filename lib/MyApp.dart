import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realmforge/Pages/Home_Page/Home.dart';

import 'Core/RiverpodStateManagement.dart';
import 'TEST/Testing.dart';


class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
return MaterialApp(
  debugShowCheckedModeBanner: false,
home: GameMapScreen(),
);
  }

  }
