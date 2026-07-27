import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mvcgetx/modules/cart/controllers/cart_controller.dart';
import 'package:mvcgetx/modules/home/controllers/product_controller.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

class ProductPage extends GetView<ProductController> {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: SizedBox(
          height: 40,
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller.searchProduct,
            builder: (context, value, child) {
              return TextField(
                controller: controller.searchProduct,
                onChanged: (val) {
                  controller.onSearchChanged(val);
                },
                decoration: InputDecoration(
                  hintText: 'Tìm kiếm sản phẩm...',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  suffixIcon: value.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 20),
                          onPressed: () {
                            controller.clearSearch();
                          },
                        )
                      : null,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  fillColor: Colors.grey[200],
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          Obx(() {
            final cartController = Get.find<CartController>();
            final totalItems = cartController.totalItems;

            return Badge(
              isLabelVisible: totalItems > 0,
              backgroundColor: Colors.redAccent,
              label: Text(
                totalItems > 99 ? '99+' : '$totalItems',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                tooltip: 'Giỏ hàng',
                onPressed: () => Get.toNamed(NameRoute.cart),
              ),
            );
          }),

          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Get.defaultDialog(
                title: 'Đăng xuất',
                middleText: 'Bạn có chắc muốn đăng xuất?',
                textConfirm: 'Đăng xuất',
                textCancel: 'Hủy',
                confirmTextColor: Colors.white,
                buttonColor: const Color(0xFF1A3A5C),
                onConfirm: () {
                  Get.offAllNamed(NameRoute.login);
                },
              );
            },
          ),
        ],
      ),

      floatingActionButton: _floatButton(),
      body: Column(
        children: [
          _CategoryFilterBar(context),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.errorMessage.value.isNotEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 48,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          controller.errorMessage.value,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.red,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => controller.loadProduct(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1A3A5C),
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Thử lại'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              if (controller.products.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 48,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Không có sản phẩm nào',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                );
              }

              if (controller.filteredProducts.isEmpty) {
                return Center(child: Text("Không tìm thấy sản phẩm nào"));
              }
              return RefreshIndicator(
                color: const Color(0xFF1A3A5C),
                onRefresh: () async {
                  await controller.loadProduct();
                },
                child: GridView.builder(
                  padding: const EdgeInsets.all(14),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.54,
                  ),
                  itemCount: controller.filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = controller.filteredProducts[index];
                    return _cardProduct(context, product);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _cardProduct(BuildContext context, ProductModel product) {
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
                            controller.setData(product);
                            Get.toNamed(NameRoute.editProduct);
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
                            controller.deleteProduct(product.id);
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
                            Get.find<CartController>().addProduct(product);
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

  Widget _floatButton() {
    return FloatingActionButton(
      backgroundColor: const Color(0xFF1A3A5C),
      child: const Icon(Icons.add, color: Color.fromARGB(255, 229, 231, 232)),
      onPressed: () {
        Get.toNamed(NameRoute.addProduct);
      },
    );
  }

  Widget _CategoryFilterBar(BuildContext context) {
    return Container(
      height: 44,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Obx(() {
        final selectedCategory = controller.filterSelectedCategory.value;
        if (controller.categoryController.categories.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ActionChip(
              label: const Text("+"),
              backgroundColor: Colors.amber,
              onPressed: () {},
            ),
          );
        }
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.categories.length + 2,
          itemBuilder: (context, index) {
            if (index == 0) {
              final isSelected = selectedCategory == null;
              return Padding(
                padding: EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text("Tất cả"),
                  selected: isSelected,
                  selectedColor: Colors.amber,
                  onSelected: (value) {
                    controller.onSelectFilterCategory(null);
                  },
                ),
              );
            }
            if (index == controller.categories.length + 1) {
              return Padding(
                padding: EdgeInsets.only(right: 8),
                child: ActionChip(label: const Text("+"), onPressed: () {}),
              );
            }
            final category = controller.categories[index - 1];
            final isSelected = selectedCategory?.id == category.id;
            return Padding(
              padding: EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(category.name),
                selected: isSelected,
                selectedColor: Colors.amber,

                onSelected: (value) {
                  controller.onSelectFilterCategory(category);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
