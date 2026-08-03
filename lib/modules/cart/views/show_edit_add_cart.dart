import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mvcgetx/modules/cart/controllers/cart_controller.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';

/// Hiển thị bottom sheet cho phép chọn số lượng trước khi thêm vào giỏ hàng
void showAddToCartDialog(ProductModel product) {
  final cartController = Get.find<CartController>();
  final quantity = 1.obs;

  // Số lượng hiện tại trong giỏ
  final currentInCart = cartController.getItemQuantity(product.id);
  // Số lượng tối đa có thể thêm
  final maxCanAdd = product.stock - currentInCart;

  // Nếu hết hàng hoặc đã đầy giỏ
  if (product.stock <= 0) {
    Get.snackbar(
      "Hết hàng",
      "Sản phẩm \"${product.name}\" đã hết hàng",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFE53935),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
    return;
  }

  if (maxCanAdd <= 0) {
    Get.snackbar(
      "Đã đạt giới hạn",
      "Bạn đã thêm tối đa ${product.stock} sản phẩm này vào giỏ",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFFF9800),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
    return;
  }

  final formattedPrice = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: 'đ',
    decimalDigits: 0,
  ).format(product.price);

  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Thanh kéo
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // Thông tin sản phẩm
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ảnh sản phẩm
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  product.linkImage,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 80,
                    height: 80,
                    color: const Color(0xFFF0F0F0),
                    child: const Icon(
                      Icons.image_not_supported_outlined,
                      size: 28,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Tên + giá + tồn kho
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      formattedPrice,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFE53935),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 14,
                          color: product.stock > 5
                              ? const Color(0xFF4CAF50)
                              : const Color(0xFFFF9800),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Tồn kho: ${product.stock}',
                          style: TextStyle(
                            fontSize: 12,
                            color: product.stock > 5
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFFFF9800),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (currentInCart > 0) ...[
                          const SizedBox(width: 8),
                          Text(
                            '(đã có $currentInCart trong giỏ)',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF8E8E93),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
          Container(height: 0.5, color: const Color(0xFFE8E8E8)),
          const SizedBox(height: 20),

          // Bộ chọn số lượng
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Số lượng',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D2D2D),
                ),
              ),
              Obx(() {
                return Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F6FA),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE0E0E0)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Nút giảm
                      _buildQuantityButton(
                        icon: Icons.remove,
                        onTap: quantity.value > 1
                            ? () => quantity.value--
                            : null,
                      ),
                      // Hiển thị số lượng
                      Container(
                        width: 50,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          '${quantity.value}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF2D2D2D),
                          ),
                        ),
                      ),
                      // Nút tăng
                      _buildQuantityButton(
                        icon: Icons.add,
                        onTap: quantity.value < maxCanAdd
                            ? () => quantity.value++
                            : null,
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),

          const SizedBox(height: 8),

          // Hiển thị tạm tính
          Obx(() {
            final subtotal = NumberFormat.currency(
              locale: 'vi_VN',
              symbol: 'đ',
              decimalDigits: 0,
            ).format(product.price * quantity.value);

            return Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Tạm tính: $subtotal',
                style: const TextStyle(fontSize: 13, color: Color(0xFF8E8E93)),
              ),
            );
          }),

          const SizedBox(height: 20),

          // Nút thêm vào giỏ
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                final qty = quantity.value;
                Get.back();
                cartController.addProductToCart(product, qty);
              },
              icon: const Icon(Icons.add_shopping_cart, size: 20),
              label: const Text(
                'Thêm vào giỏ hàng',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A3A5C),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ),

          // Safe area bottom padding
          SizedBox(height: MediaQuery.of(Get.context!).padding.bottom),
        ],
      ),
    ),
    isScrollControlled: true,
  );
}

Widget _buildQuantityButton({required IconData icon, VoidCallback? onTap}) {
  final isDisabled = onTap == null;
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      padding: const EdgeInsets.all(10),
      child: Icon(
        icon,
        size: 18,
        color: isDisabled ? const Color(0xFFBDBDBD) : const Color(0xFF1A3A5C),
      ),
    ),
  );
}
