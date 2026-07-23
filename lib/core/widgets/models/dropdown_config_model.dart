import 'package:flutter/material.dart';

class DropdownConfigModel<T> {
  final T? value;
  final List<T> items;
  final String Function(T) displayText;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final String hintText;
  final IconData? prefixIcon;
  final Color prefixIconColor;
  final double prefixIconSize;
  final Color fillColor;
  final double borderRadius;
  final Color focusedBorderColor;
  final Color errorBorderColor;
  final double fontSize;
  final Color hintColor;
  final Color dropdownColor;
  final IconData dropdownIcon;
  final Color dropdownIconColor;
  final bool isExpanded;

  DropdownConfigModel({
    required this.items,
    required this.displayText,
    this.value,
    this.onChanged,
    this.validator,
    this.hintText = 'Chọn một mục',
    this.prefixIcon,
    this.prefixIconColor = const Color(0xFF1A3A5C),
    this.prefixIconSize = 20,
    this.fillColor = const Color(0xFFF5F6FA),
    this.borderRadius = 12,
    this.focusedBorderColor = const Color(0xFF1A3A5C),
    this.errorBorderColor = Colors.redAccent,
    this.fontSize = 14,
    this.hintColor = const Color(0xFFB0B0B0),
    this.dropdownColor = Colors.white,
    this.dropdownIcon = Icons.keyboard_arrow_down_rounded,
    this.dropdownIconColor = const Color(0xFF1A3A5C),
    this.isExpanded = true,
  });
}
