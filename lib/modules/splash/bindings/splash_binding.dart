import 'package:get/get.dart';
import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';
import 'package:mvcgetx/modules/splash/controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BaseApiService());
    Get.lazyPut<IAuthRepository>(
      () => AuthRepositoryImpl(apiService: BaseApiService()),
    );
    Get.lazyPut(() => IAuthRepository);
    Get.put(SplashController(repo: Get.find()));
  }
}
