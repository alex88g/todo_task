// lib/theme/shadows.dart

import 'package:flutter/material.dart';

class AppShadows {
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x22000000),
      blurRadius: 18,
      offset: Offset(0, 6),
    ),
    BoxShadow(
      color: Color(0x11FFFFFF),
      blurRadius: 6,
      offset: Offset(-4, -4),
    ),
  ];
}
