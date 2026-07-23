import 'package:flutter/material.dart';

class LogoConfigModel {
  final String imagePath;
  final double size;
  final BoxFit fit;
  final Color backgroundColor;
  final bool showShadow;
  final Color shadowColor;
  final double shadowBlurRadius;
  final Offset shadowOffset;

  LogoConfigModel({
    required this.imagePath,
    this.size = 100,
    this.fit = BoxFit.cover,
    this.backgroundColor = Colors.white,
    this.showShadow = true,
    this.shadowColor = Colors.black12,
    this.shadowBlurRadius = 16,
    this.shadowOffset = const Offset(0, 4),
  });
}
