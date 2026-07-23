import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:mvcgetx/modules/cart/models/cart_model.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';

class CartController extends GetxController {
  final cartItems = <CartModel>[].obs;
  late Box _cartBox;
  int get totalItems => cartItems.fold<int>(0, (sum, item) => sum + item.count);
  int get totalUniqueItems => cartItems.length;
  double get totalPrice => cartItems.fold<double>(
    0.0,
    (sum, item) => sum + (item.price * item.count),
  );

  @override
  void onInit() {
    super.onInit();
    _cartBox = Hive.box('cart_Box');
    loadCartItem();
  }

  void loadCartItem() {
    try {
      final List<dynamic> rawList = _cartBox.get(
        'cart_items',
        defaultValue: [],
      );
      final loaded = rawList.map((item) {
        if (item is Map) {
          return CartModel.fromJson(Map<String, dynamic>.from(item));
        }
        return item as CartModel;
      }).toList();
      cartItems.assignAll(loaded);
    } catch (e) {
      print("Lỗi khi tải giỏ hàng: $e");
    }
  }

  Future<void> _saveCartToHive() async {
    try {
      final jsonList = cartItems.map((e) => e.toJson()).toList();
      await _cartBox.put('cart_items', jsonList);
    } catch (e) {
      print("Lỗi khi lưu giỏ hàng: $e");
    }
  }

  void addProduct(ProductModel product) {
    if (product.stock <= 0) {
      Get.snackbar(
        "Thông báo",
        "Sản phẩm ${product.name} hiện đang hết hàng",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final index = cartItems.indexWhere((item) => item.id == product.id);

    if (index != -1) {
      final currentCartItem = cartItems[index];
      if (currentCartItem.count >= product.stock) {
        Get.snackbar(
          "Cảnh báo",
          "Số lượng trong giỏ hàng đã đạt giới hạn tồn kho (${product.stock})",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orangeAccent,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 2),
        );
        return;
      }
      currentCartItem.count++;
      cartItems.refresh();
      _saveCartToHive();

      Get.snackbar(
        "Thành công",
        "Đã tăng số lượng ${product.name} lên ${currentCartItem.count}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF1A3A5C),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
    } else {
      final cartAdd = CartModel(
        id: product.id,
        name: product.name,
        code: product.code,
        price: product.price,
        stock: product.stock,
        linkImage: product.linkImage,
        description: product.description,
        count: 1,
      );
      cartItems.add(cartAdd);
      _saveCartToHive();

      Get.snackbar(
        "Thành công",
        "Đã thêm ${product.name} vào giỏ hàng",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF1A3A5C),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
    }
  }

  void increaseQuantity(CartModel item) {
    if (item.count >= item.stock) {
      Get.snackbar(
        "Cảnh báo",
        "Số lượng đã đạt tồn kho tối đa (${item.stock})",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
      return;
    }
    item.count++;
    cartItems.refresh();
    _saveCartToHive();
  }

  void decreaseQuantity(CartModel item) {
    if (item.count > 1) {
      item.count--;
      cartItems.refresh();
      _saveCartToHive();
    } else {
      removeItem(item);
    }
  }

  void removeItem(CartModel item) {
    cartItems.removeWhere((element) => element.id == item.id);
    _saveCartToHive();
    Get.snackbar(
      "Thông báo",
      "Đã xóa ${item.name} khỏi giỏ hàng",
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
    );
  }

  void clearCart() {
    cartItems.clear();
    _saveCartToHive();
  }
}
