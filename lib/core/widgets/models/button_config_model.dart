import 'package:flutter/material.dart';

class ButtonConfigModel {
  final String text;
  final bool isLoading;
  final bool isEnable;
  final VoidCallback onpress;
  final Color backgroundColor;
  final Color foregroundColor;
  final double borderRadius;
  final double height;
  final double fontSize;
  final FontWeight fontWeight;
  final double elevation;

  ButtonConfigModel({
    required this.text,
    this.isLoading = false,
    this.isEnable = true,
    required this.onpress,
    this.backgroundColor = const Color(0xFF1A3A5C),
    this.foregroundColor = Colors.white,
    this.borderRadius = 12,
    this.height = 50,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    this.elevation = 0,
  });
}
