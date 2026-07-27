import 'package:get/instance_manager.dart';
import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/core/network/storage/token_storage.dart';
import 'package:mvcgetx/modules/auth/controllers/auth_controller.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IAuthRepository>(
      () => AuthRepositoryImpl(
        apiService: Get.find<BaseApiService>(),
        tokenStorage: Get.find<ITokenStorage>(),
      ),
    );
    Get.lazyPut(() => AuthController(Get.find()));
  }
}
