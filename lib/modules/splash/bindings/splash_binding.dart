import 'package:get/get.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';
import 'package:mvcgetx/modules/splash/controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IAuthRepository>(
      () =>
          AuthRepositoryImpl(apiService: Get.find(), tokenStorage: Get.find()),
    );
    Get.lazyPut(() => IAuthRepository);
    Get.put(SplashController(repo: Get.find()));
  }
}
