import 'package:flutter/material.dart';
import 'package:mvcgetx/core/widgets/models/textfield_config_model.dart';

class BaseTextfield extends StatelessWidget {
  final TextfieldConfigModel config;
  const BaseTextfield({Key? key, required this.config}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: config.controller,
      obscureText: config.isPassword,
      validator: config.validator,
      keyboardType: config.keyboardType,
      maxLines: config.maxLines,
      focusNode: config.focusNode,
      onFieldSubmitted: (value) {
        FocusScope.of(context).requestFocus(config.nextFocusNode);
      },
      inputFormatters: [],

      style: TextStyle(fontSize: config.fontSize),
      decoration: InputDecoration(
        prefixIcon: config.prefixIcon != null
            ? Icon(
                config.prefixIcon,
                color: config.prefixIconColor,
                size: config.prefixIconSize,
              )
            : null,
        hintText: config.hintText,
        hintStyle: TextStyle(
          color: config.hintColor,
          fontSize: config.fontSize,
        ),
        filled: true,
        fillColor: config.fillColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
