import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mvcgetx/modules/cart/views/show_edit_add_cart.dart';
import 'package:mvcgetx/modules/home/controllers/product_controller.dart';
import 'package:mvcgetx/modules/home/controllers/product_edit_add_controller.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

class CardProduct extends GetView<ProductController> {
  final ProductModel product;
  CardProduct(BuildContext context, {super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final productEditAddController = Get.find<ProductEditAddController>();
    final formattedPrice = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: 'đ',
      decimalDigits: 0,
    ).format(product.price);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    product.linkImage,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFF0F0F0),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_not_supported_outlined,
                            size: 32,
                            color: Color(0xFFBDBDBD),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Không có ảnh',
                            style: TextStyle(
                              fontSize: 9,
                              color: Color(0xFFBDBDBD),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (product.category != null)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF1A3A5C,
                          ).withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          product.category!.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: product.stock > 0
                            ? const Color(0xFF4CAF50).withValues(alpha: 0.88)
                            : const Color(0xFFE53935).withValues(alpha: 0.88),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        product.stock > 0 ? 'Còn ${product.stock}' : 'Hết hàng',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên sản phẩm
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2D2D2D),
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 3),

                  Text(
                    'Mã: ${product.code}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF8E8E93),
                    ),
                  ),
                  const Spacer(),

                  Text(
                    formattedPrice,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFE53935),
                    ),
                  ),
                  const SizedBox(height: 6),

                  Container(height: 0.5, color: const Color(0xFFE8E8E8)),

                  SizedBox(
                    height: 32,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildActionIcon(
                          icon: Icons.edit_outlined,
                          color: const Color(0xFF1A3A5C),
                          onTap: () {
                            productEditAddController.setData(product);
                            Get.toNamed(
                              NameRoute.formProduct,
                              arguments: {"isEdit": true},
                            );
                          },
                        ),
                        Container(
                          width: 0.5,
                          height: 16,
                          color: const Color(0xFFE0E0E0),
                        ),
                        _buildActionIcon(
                          icon: Icons.delete_outline,
                          color: const Color(0xFFE53935),
                          onTap: () {
                            Get.defaultDialog(
                              title: 'Xóa sản phẩm',
                              middleText:
                                  "Bạn có chắc muốn xóa sản phẩm ${product.name}",
                              textConfirm: 'Xác nhận',
                              textCancel: 'Hủy',
                              confirmTextColor: Colors.white,
                              buttonColor: const Color(0xFF1A3A5C),
                              onConfirm: () {
                                Get.back();
                                controller.deleteProduct(product.id);
                                controller.cartController.clearItemSelect(
                                  product,
                                );
                              },
                            );
                          },
                        ),
                        Container(
                          width: 0.5,
                          height: 16,
                          color: const Color(0xFFE0E0E0),
                        ),
                        _buildActionIcon(
                          icon: Icons.add_shopping_cart_sharp,
                          color: const Color(0xFF4CAF50),
                          onTap: () {
                            showAddToCartDialog(product);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
}
