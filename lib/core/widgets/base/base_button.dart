import 'package:flutter/material.dart';
import 'package:mvcgetx/core/widgets/models/button_config_model.dart';

class BaseButton extends StatelessWidget {
  final ButtonConfigModel config;
  const BaseButton({Key? key, required this.config}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool canPress = !config.isLoading && config.isEnable;
    return SizedBox(
      width: double.infinity,
      height: config.height,
      child: ElevatedButton(
        onPressed: canPress ? config.onpress : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: config.backgroundColor,
          foregroundColor: config.foregroundColor,
          disabledBackgroundColor: config.backgroundColor.withOpacity(0.5),
          disabledForegroundColor: config.foregroundColor.withOpacity(0.7),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(config.borderRadius),
          ),
          elevation: config.elevation,
        ),
        child: config.isLoading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    config.foregroundColor,
                  ),
                ),
              )
            : Text(
                config.text,
                style: TextStyle(
                  fontSize: config.fontSize,
                  fontWeight: config.fontWeight,
                ),
              ),
      ),
    );
  }
}
