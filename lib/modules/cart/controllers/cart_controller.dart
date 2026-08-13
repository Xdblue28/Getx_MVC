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

  @override
  void onReady() {
    super.onReady();
    handleAgurment();
  }

  void handleAgurment() {
    final Map<String, dynamic>? args = Get.arguments as Map<String, dynamic>?;
    if (args == null) return;
    final List<CartModel> newCartList = args['tempList'] ?? [];
    final List<int> deletedIds = args['deletedIds'] ?? [];
    bool isChanged = false;
    if (deletedIds.isNotEmpty) {
      cartItems.removeWhere((item) => deletedIds.contains(item.id));
      isChanged = true;
    }
    if (newCartList.isNotEmpty) {
      for (var newItem in newCartList) {
        final index = cartItems.indexWhere((item) => item.id == newItem.id);
        if (index >= 0) {
          final newCount = cartItems[index].count + newItem.count;
          if (newCount > newItem.stock) {
            cartItems[index].count = newItem.stock;
            Get.snackbar(
              "Vượt tồn kho",
              "\"${newItem.name}\" đã được giới hạn tại ${newItem.stock} (tối đa tồn kho)",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: const Color(0xFFFF9800),
              colorText: Colors.white,
              margin: const EdgeInsets.all(12),
              duration: const Duration(seconds: 2),
            );
          } else {
            cartItems[index].count = newCount;
          }
          isChanged = true;
        } else {
          if (newItem.count > newItem.stock) {
            newItem.count = newItem.stock;
          }
          cartItems.add(newItem);
          isChanged = true;
        }
      }
    }

    if (isChanged) {
      cartItems.refresh();
      _saveCartToHive();
    }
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

  int getQuantityInCart(int productId) {
    final index = cartItems.indexWhere((item) => item.id == productId);
    return index >= 0 ? cartItems[index].count : 0;
  }
}
