import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextfieldConfigModel {
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final String? Function(String?)? validator;
  final IconData? prefixIcon;
  final Color prefixIconColor;
  final double prefixIconSize;
  final Color fillColor;
  final double borderRadius;
  final Color focusedBorderColor;
  final Color errorBorderColor;
  final double fontSize;
  final Color hintColor;
  final TextInputType? keyboardType;
  final int maxLines;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final TextInputFormatter? inputFormatter;
  final VoidCallback? ontap;
  TextfieldConfigModel({
    required this.controller,
    required this.hintText,
    required this.isPassword,
    required this.validator,
    this.focusNode,
    this.nextFocusNode,
    this.prefixIcon,
    this.prefixIconColor = const Color(0xFF1A3A5C),
    this.prefixIconSize = 20,
    this.fillColor = const Color(0xFFF5F6FA),
    this.borderRadius = 12,
    this.focusedBorderColor = const Color(0xFF1A3A5C),
    this.errorBorderColor = Colors.redAccent,
    this.fontSize = 14,
    this.hintColor = const Color(0xFFB0B0B0),
    this.keyboardType,
    this.maxLines = 1,
    this.inputFormatter,
    this.ontap,
  });
}
