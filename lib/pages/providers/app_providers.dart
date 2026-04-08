import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/legacy.dart';

const redVioletColor = Color(0xFFC71585);

final count = Provider((ref) => 0);
final counterProvider = StateProvider<int>((ref) => 0);
final brightnessProvider = StateProvider<Brightness>((ref) => Brightness.light);
final colorProvider = StateProvider<Color>((ref) => redVioletColor);
final colorSchemeProvider = StateProvider<ColorScheme>((ref) {
  return ColorScheme.fromSeed(
    seedColor: ref.watch(colorProvider),
    brightness: ref.watch(brightnessProvider),
  );
});