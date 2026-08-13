import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

class AuthController extends GetxController {
  final IAuthRepository _repo;
  AuthController(this._repo);
  final isLoading = false.obs;
  final errMessage = "".obs;
  final usernameText = TextEditingController();
  final passwordText = TextEditingController();
  final FocusNode focusUsernameText = FocusNode();
  final FocusNode focusPasswordText = FocusNode();

  Future<void> login() async {
    try {
      isLoading.value = true;
      errMessage.value = "";
      await _repo.login(
        username: usernameText.text,
        password: passwordText.text,
      );
      print("[auth_controller]: đã gọi tới api login thành công");
      Get.offAllNamed(NameRoute.home);
      Get.snackbar(
        "Chào mừng",
        "Bạn đã đăng nhập thành công",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      String errorMessage = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar("Lỗi đăng nhập", errorMessage);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _repo.logout();
    Get.offAllNamed('/login');
  }
}
