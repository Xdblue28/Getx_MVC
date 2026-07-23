import 'package:get/instance_manager.dart';
import 'package:mvcgetx/modules/category/repositories/category_repository.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CategoryRepository());
  }
}
