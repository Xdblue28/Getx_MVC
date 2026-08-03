import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:mvcgetx/modules/cart/models/cart_model.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';

class CartController extends GetxController {
  final cartItems = <CartModel>[].obs;
  late Box _cartBox;
  int get totalItems => cartItems.length;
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

  void addProductToCart(ProductModel product, int quantity) {
    if (quantity <= 0) {
      return;
    }

    if (product.stock <= 0) {
      Get.snackbar(
        "Không thể thêm",
        "Sản phẩm \"${product.name}\" đã hết hàng",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE53935),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final index = cartItems.indexWhere((item) => item.id == product.id);

    if (index >= 0) {
      final currentCount = cartItems[index].count;
      final newCount = currentCount + quantity;

      if (newCount > product.stock) {
        Get.snackbar(
          "Vượt tồn kho",
          "Số lượng vượt quá tồn kho (còn ${product.stock}, đã có $currentCount trong giỏ)",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFFF9800),
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 2),
        );
        return;
      }

      cartItems[index].count = newCount;
      cartItems.refresh();
    } else {
      if (quantity > product.stock) {
        Get.snackbar(
          "Vượt tồn kho",
          "Số lượng vượt quá tồn kho (còn ${product.stock} sản phẩm)",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFFF9800),
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 2),
        );
        return;
      }

      cartItems.add(
        CartModel(
          id: product.id,
          name: product.name,
          code: product.code,
          price: product.price,
          stock: product.stock,
          linkImage: product.linkImage,
          description: product.description,
          count: quantity,
        ),
      );
    }

    _saveCartToHive();

    Get.snackbar(
      "Thành công",
      "Đã thêm \"${product.name}\" x$quantity vào giỏ hàng",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 2),
      icon: const Padding(
        padding: EdgeInsets.only(left: 8),
        child: Icon(Icons.check_circle, color: Colors.white),
      ),
    );
  }

  void removeItem(CartModel item) {
    cartItems.removeWhere((e) => e.id == item.id);
    _saveCartToHive();
  }

  void increaseQuantity(CartModel item) {
    final index = cartItems.indexWhere((e) => e.id == item.id);
    if (index < 0) return;

    if (cartItems[index].count >= cartItems[index].stock) {
      Get.snackbar(
        "Đã đạt giới hạn",
        "Tồn kho chỉ còn ${cartItems[index].stock} sản phẩm",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF9800),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    cartItems[index].count++;
    cartItems.refresh();
    _saveCartToHive();
  }

  void decreaseQuantity(CartModel item) {
    final index = cartItems.indexWhere((e) => e.id == item.id);
    if (index < 0) return;

    if (cartItems[index].count <= 1) {
      cartItems.removeAt(index);
    } else {
      cartItems[index].count--;
      cartItems.refresh();
    }
    _saveCartToHive();
  }

  int getItemQuantity(int productId) {
    final index = cartItems.indexWhere((e) => e.id == productId);
    if (index < 0) return 0;
    return cartItems[index].count;
  }

  void clearCart() {
    cartItems.clear();
    _saveCartToHive();
  }

  void clearItemSelect(ProductModel product) {
    final index = cartItems.indexWhere((e) => e.id == product.id);
    cartItems.removeAt(index);
  }
}
