import 'package:flutter_riverpod/legacy.dart';


final indexPagesProvider = StateProvider<int>((ref) => 0);

final SizeHeightProvider = StateProvider<double>((ref) => 0);
final SizeWidthProvider = StateProvider<double>((ref) => 0);

final CurrentYProvider = StateProvider<int>((ref) => 0);
final CurrentXProvider = StateProvider<int>((ref) => 0);
