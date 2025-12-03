// lib/widgets/glass.dart

import 'dart:ui';
import 'package:flutter/material.dart';

class Glass extends StatelessWidget {
  final Widget child;
  final double blur;
  final double opacity;
  final BorderRadius radius;
  final Color borderColor;

  const Glass({
    super.key,
    required this.child,
    this.blur = 18,
    this.opacity = 0.15,
    this.radius = const BorderRadius.all(Radius.circular(20)),
    this.borderColor = const Color(0x22FFFFFF),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(opacity),
            borderRadius: radius,
            border: Border.all(color: borderColor, width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }
}
