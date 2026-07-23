import 'package:flutter/material.dart';
import 'package:mvcgetx/core/widgets/models/dropdown_config_model.dart';

class BaseDropdown<T> extends StatelessWidget {
  final DropdownConfigModel<T> config;
  const BaseDropdown({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(config.borderRadius);

    return DropdownButtonFormField<T>(
      initialValue: config.value,
      validator: config.validator,
      isExpanded: config.isExpanded,
      dropdownColor: config.dropdownColor,
      borderRadius: radius,
      icon: Icon(config.dropdownIcon, color: config.dropdownIconColor),
      hint: Text(
        config.hintText,
        style: TextStyle(fontSize: config.fontSize, color: config.hintColor),
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: config.fillColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        prefixIcon: config.prefixIcon != null
            ? Icon(
                config.prefixIcon,
                color: config.prefixIconColor,
                size: config.prefixIconSize,
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: config.focusedBorderColor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: config.errorBorderColor, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: config.errorBorderColor, width: 1.5),
        ),
      ),
      items: config.items.map((T item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(
            config.displayText(item),
            style: TextStyle(
              fontSize: config.fontSize,
              color: const Color(0xFF2D2D2D),
            ),
          ),
        );
      }).toList(),
      onChanged: config.onChanged,
    );
  }
}
