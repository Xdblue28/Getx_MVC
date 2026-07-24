import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

class AuthController extends GetxController {
  final IAuthRepository _repo;
  AuthController(this._repo);
  final isLoading = false.obs;
  final errMessage = "".obs;
  final usernametext = TextEditingController();
  final passwordtext = TextEditingController();

  Future<void> login({
    required String username,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errMessage.value = "";
      await _repo.login(username: username, password: password);
      print("[auth_controller]: đã gọi tới api login thành công");
      Get.offAllNamed(NameRoute.home);
      Get.snackbar(
        "Chào mừng",
        "Bạn đã đăng nhập thành công",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar("Lỗi đăng nhập", e.toString().replaceAll("Exception", ""));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _repo.deleteToken();
    Get.offAllNamed('/login');
  }
}
