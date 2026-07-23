import 'package:get/instance_manager.dart';
import 'package:mvcgetx/modules/auth/controllers/auth_controller.dart';
import 'package:mvcgetx/modules/auth/repositories/auth_repository.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepository());
    Get.lazyPut(() => AuthController());
  }
}
