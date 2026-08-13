import 'package:flutter/material.dart';
import 'package:mvcgetx/core/widgets/models/textfield_config_model.dart';

class BaseTextfield extends StatefulWidget {
  final TextfieldConfigModel config;
  const BaseTextfield({Key? key, required this.config}) : super(key: key);

  @override
  State<BaseTextfield> createState() => _BaseTextFieldState();
}

class _BaseTextFieldState extends State<BaseTextfield> {
  final GlobalKey<FormFieldState> _keyfield = GlobalKey<FormFieldState>();

  @override
  void initState() {
    super.initState();
    widget.config.focusNode?.addListener(onFocusChange);
  }

  @override
  void dispose() {
    widget.config.focusNode?.removeListener(onFocusChange);
    super.dispose();
  }

  void onFocusChange() {
    if (widget.config.focusNode?.hasFocus == true) {
      if (_keyfield.currentState?.hasError ?? false) {
        _keyfield.currentState?.reset();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: _keyfield,
      controller: widget.config.controller,
      obscureText: widget.config.isPassword,
      validator: widget.config.validator,
      keyboardType: widget.config.keyboardType,
      maxLines: widget.config.maxLines,
      focusNode: widget.config.focusNode,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onFieldSubmitted: (value) {
        if (widget.config.nextFocusNode != null) {
          FocusScope.of(context).requestFocus(widget.config.nextFocusNode);
        } else {
          FocusScope.of(context).unfocus();
        }
      },
      inputFormatters: [],

      style: TextStyle(fontSize: widget.config.fontSize),
      decoration: InputDecoration(
        prefixIcon: widget.config.prefixIcon != null
            ? Icon(
                widget.config.prefixIcon,
                color: widget.config.prefixIconColor,
                size: widget.config.prefixIconSize,
              )
            : null,
        hintText: widget.config.hintText,
        hintStyle: TextStyle(
          color: widget.config.hintColor,
          fontSize: widget.config.fontSize,
        ),
        filled: true,
        fillColor: widget.config.fillColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
