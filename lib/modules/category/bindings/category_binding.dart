import 'package:get/instance_manager.dart';
import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/modules/category/controllers/category_controller.dart';
import 'package:mvcgetx/modules/category/repositories/category_repository.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BaseApiService());
    Get.lazyPut<ICategoryRepository>(() => CategoryRepositoryImpl(Get.find()));
    Get.lazyPut(() => CategoryController(Get.find()));
  }
}
