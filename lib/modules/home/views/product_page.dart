import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/modules/cart/arguments/cart_argument.dart';
import 'package:mvcgetx/modules/category/views/show_add_category.dart';
import 'package:mvcgetx/modules/home/arguments/form_product_argument.dart';
import 'package:mvcgetx/modules/home/controllers/product_controller.dart';
import 'package:mvcgetx/modules/home/views/card_product.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

class ProductPage extends GetView<ProductController> {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A3A5C),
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
                  fillColor: const Color.fromARGB(255, 242, 242, 242),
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
            return Badge(
              isLabelVisible: controller.totalItem > 0,
              backgroundColor: Colors.redAccent,
              label: Text(
                controller.totalItem > 99 ? '99+' : '${controller.totalItem}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                color: const Color.fromARGB(255, 253, 253, 253),
                tooltip: 'Giỏ hàng',
                onPressed: () async {
                  Get.closeAllSnackbars();

                  final tempList = controller.tempCartList.toList();
                  controller.tempCartList.clear();
                  final result = await Get.toNamed(
                    NameRoute.cart,
                    arguments: CartArgument(
                      tempList: tempList,
                      deleteIds: controller.tempCartDeleteList.toList(),
                    ),
                  );
                  controller.updateCartFromBack(result);
                },
              ),
            );
          }),

          IconButton(
            icon: const Icon(Icons.logout),
            color: Colors.white,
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
                        color: Color.fromARGB(255, 48, 37, 146),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Không có sản phẩm nào',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color.fromARGB(255, 62, 40, 171),
                        ),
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
                child: NotificationListener<ScrollNotification>(
                  onNotification: (ScrollNotification scrollInfo) {
                    if (scrollInfo.metrics.pixels >=
                        scrollInfo.metrics.maxScrollExtent * 0.9) {
                      controller.loadMoreProduct();
                    }
                    return false;
                  },

                  child: Column(
                    children: [
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.all(14),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.54,
                              ),
                          itemCount: controller.filteredProducts.length,
                          itemBuilder: (context, index) {
                            final product = controller.filteredProducts[index];
                            return CardProduct(context, product: product);
                          },
                        ),
                      ),
                      Obx(() {
                        if (controller.isLoadingMore.value) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF1A3A5C),
                                ),
                              ),
                            ),
                          );
                        }
                        return SizedBox.shrink();
                      }),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _floatButton() {
    return FloatingActionButton(
      backgroundColor: const Color(0xFF1A3A5C),
      child: const Icon(Icons.add, color: Color.fromARGB(255, 229, 231, 232)),
      onPressed: () {
        Get.toNamed(
          NameRoute.formProduct,
          // arguments: FormProductArgument(isEdit: false),
          arguments: FormProductArgument(isEdit: false),
        );
      },
    );
  }

  Widget _CategoryFilterBar(BuildContext context) {
    return Container(
      height: 44,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Obx(() {
        final selectedCategory = controller.filterSelectedCategory.value;
        if (controller.categories.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ActionChip(
              label: const Text("+"),
              backgroundColor: Colors.amber,
              onPressed: () {
                Get.bottomSheet(
                  const ShowAddCategory(),
                  isScrollControlled: true,
                );
              },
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
                child: ActionChip(
                  label: const Text("+"),
                  onPressed: () {
                    Get.bottomSheet(
                      const ShowAddCategory(),
                      isScrollControlled: true,
                    );
                  },
                ),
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

  // Widget _showListCategory(BuildContext context) {
  //   ret
  // }
}
