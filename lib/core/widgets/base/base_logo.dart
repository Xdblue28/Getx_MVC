import 'package:flutter/material.dart';
import 'package:mvcgetx/core/widgets/models/logo_config_model.dart';

class BaseLogo extends StatelessWidget {
  final LogoConfigModel config;
  const BaseLogo({Key? key, required this.config}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: config.size,
      height: config.size,
      decoration: BoxDecoration(
        color: config.backgroundColor,
        shape: BoxShape.circle,
        boxShadow: config.showShadow
            ? [
                BoxShadow(
                  color: config.shadowColor,
                  blurRadius: config.shadowBlurRadius,
                  offset: config.shadowOffset,
                ),
              ]
            : null,
      ),
      child: ClipOval(
        child: Image.asset(
          config.imagePath,
          width: config.size,
          height: config.size,
          fit: config.fit,
        ),
      ),
    );
  }
}
