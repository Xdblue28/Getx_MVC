import 'package:get/get.dart';
import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/modules/cart/controllers/cart_controller.dart';
import 'package:mvcgetx/modules/category/controllers/category_controller.dart';
import 'package:mvcgetx/modules/category/repositories/category_repository.dart';
import 'package:mvcgetx/modules/home/controllers/product_controller.dart';
import 'package:mvcgetx/modules/home/controllers/product_edit_add_controller.dart';
import 'package:mvcgetx/modules/home/repositories/product_repository.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IProductRepository>(
      () => ProductRepositoryImpl(Get.find<BaseApiService>()),
    );
    Get.lazyPut<ICategoryRepository>(
      () => CategoryRepositoryImpl(Get.find<BaseApiService>()),
    );
    Get.lazyPut(() => ProductController(repo: Get.find<IProductRepository>()));
    Get.lazyPut(() => CartController(), fenix: true);
    Get.lazyPut(() => CategoryController(Get.find()));
    Get.lazyPut(() => ProductEditAddController(repo: Get.find()));
  }
}
