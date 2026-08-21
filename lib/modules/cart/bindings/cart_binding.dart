import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:mvcgetx/modules/cart/arguments/cart_argument.dart';
import 'package:mvcgetx/modules/cart/controllers/cart_controller.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    final args = Get.arguments as CartArgument?;

    Get.lazyPut(
      () => CartController(
        newCartList: args?.tempList ?? [],
        deletedIds: args?.deleteIds ?? [],
      ),
    );
  }
}
