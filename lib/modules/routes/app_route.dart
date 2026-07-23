import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:mvcgetx/modules/auth/bindings/auth_binding.dart';
import 'package:mvcgetx/modules/auth/view/login_page.dart';
import 'package:mvcgetx/modules/cart/bindings/cart_binding.dart';
import 'package:mvcgetx/modules/cart/views/cart_page.dart';
import 'package:mvcgetx/modules/home/bindings/product_binding.dart';
import 'package:mvcgetx/modules/home/views/add_product_page.dart';
import 'package:mvcgetx/modules/home/views/edit_product_page.dart';
import 'package:mvcgetx/modules/home/views/product_page.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';
import 'package:mvcgetx/modules/splash/bindings/splash_binding.dart';
import 'package:mvcgetx/modules/splash/views/splash_page.dart';

class AppRoute {
  static final pages = [
    GetPage(
      name: NameRoute.initial,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: NameRoute.login,
      page: () => LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: NameRoute.home,
      page: () => ProductPage(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: NameRoute.addProduct,
      page: () => AddProductPage(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: NameRoute.editProduct,
      page: () => EditProductPage(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: NameRoute.cart,
      page: () => const CartPage(),
      binding: CartBinding(),
    ),
  ];
}
