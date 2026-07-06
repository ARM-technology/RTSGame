import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flame/game.dart';
import '../../Core/RiverpodStateManagement.dart';
import '../../Flame/Map/MapGame.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  @override
  void initState() {
    super.initState();

  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ref.read(SizeHeightProvider.notifier).state = MediaQuery.of(context).size.height;
    ref.read(SizeWidthProvider.notifier).state = MediaQuery.of(context).size.width;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(
        game: MapGame(),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}