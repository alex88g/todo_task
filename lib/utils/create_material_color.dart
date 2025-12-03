// lib/utils/create_material_color.dart

import 'package:flutter/material.dart';

MaterialColor createMaterialColor(Color color) {
  List strengths = <double>[.05];
  final swatch = <int, Color>{};
  final int r = color.red, g = color.green, b = color.blue;

  for (int i = 1; i < 10; i++) {
    strengths.add(0.1 * i);
  }

  for (var strength in strengths) {
    final double ds = 0.5 - strength;
    swatch[(strength * 1000).round()] = Color.fromRGBO(
      r + ((r - 255) * ds).round(),
      g + ((g - 255) * ds).round(),
      b + ((b - 255) * ds).round(),
      1,
    );
  }

  return MaterialColor(color.value, swatch);
}
