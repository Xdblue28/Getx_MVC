import 'package:get/get.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';
import 'package:mvcgetx/modules/splash/controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepository());
    Get.put(SplashController());
  }
}
