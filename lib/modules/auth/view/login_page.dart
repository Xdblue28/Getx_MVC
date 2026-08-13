import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:mvcgetx/core/widgets/base/base_button.dart';
import 'package:mvcgetx/core/widgets/base/base_logo.dart';
import 'package:mvcgetx/core/widgets/base/base_textfield.dart';
import 'package:mvcgetx/core/widgets/models/button_config_model.dart';
import 'package:mvcgetx/core/widgets/models/logo_config_model.dart';
import 'package:mvcgetx/core/widgets/models/textfield_config_model.dart';
import 'package:mvcgetx/modules/auth/utils/validator.dart';
import 'package:mvcgetx/modules/auth/controllers/auth_controller.dart';

class LoginPage extends GetView<AuthController> {
  final _formKey = GlobalKey<FormState>();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    BaseLogo(
                      config: LogoConfigModel(
                        imagePath: 'assets/images/antmart_logo.png',
                        size: 100,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'ANTMART',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A3A5C),
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Đăng nhập để tiếp tục',
                      style: TextStyle(fontSize: 14, color: Color(0xFF8E8E93)),
                    ),
                    const SizedBox(height: 36),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Username
                          BaseTextfield(
                            config: TextfieldConfigModel(
                              focusNode: controller.focusUsernameText,
                              nextFocusNode: controller.focusPasswordText,
                              controller: controller.usernameText,
                              hintText: 'Tên đăng nhập',
                              isPassword: false,
                              validator: (value) =>
                                  Validator.validateUsername(value),
                              prefixIcon: Icons.person_outline,
                            ),
                          ),
                          const SizedBox(height: 16),

                          BaseTextfield(
                            config: TextfieldConfigModel(
                              focusNode: controller.focusPasswordText,
                              controller: controller.passwordText,
                              hintText: 'Mật khẩu',
                              isPassword: true,
                              validator: (value) =>
                                  Validator.validatePassword(value),
                              prefixIcon: Icons.lock_outline,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Obx(() {
                            return BaseButton(
                              config: ButtonConfigModel(
                                text: 'Đăng nhập',
                                isLoading: controller.isLoading.value,
                                onpress: () {
                                  FocusScope.of(context).unfocus();
                                  if (_formKey.currentState!.validate()) {
                                    controller.login();
                                  }
                                },
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Footer
                    const Text(
                      '© 2026 AntMart',
                      style: TextStyle(fontSize: 12, color: Color(0xFFB0B0B0)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
