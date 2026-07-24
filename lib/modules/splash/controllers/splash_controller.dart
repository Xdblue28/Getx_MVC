import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

class SplashController extends GetxController {
  final IAuthRepository _repo;
  SplashController({required this._repo});

  @override
  void onReady() {
    super.onReady();
    print("Đã chạy on ready");
    _checkLoginAndNavigate();
  }

  Future<void> _checkLoginAndNavigate() async {
    await Future.delayed(const Duration(milliseconds: 3000));
    final isLoggedIn = _repo.isUserLoggedIn();
    if (isLoggedIn) {
      print("đã có token route tới home");
      Get.offAllNamed(NameRoute.home);
    } else {
      print("chưa có token");
      Get.offAllNamed(NameRoute.login);
    }
  }
}
