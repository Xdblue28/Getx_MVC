import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/modules/cart/models/cart_model.dart';
import 'package:mvcgetx/modules/category/controllers/category_controller.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';
import 'package:mvcgetx/modules/home/repositories/product_repository.dart';

class ProductController extends GetxController {
  final IProductRepository _repo;
  ProductController({required this._repo});

  final CategoryController categoryController = Get.find<CategoryController>();
  List<CategoryModel> get categories => categoryController.categories;

  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = "".obs;

  final filterSelectedCategory = Rxn<CategoryModel>();
  final formSelectedCategory = Rxn<CategoryModel>();
  final selectedStatus = 1.obs;

  final searchProduct = TextEditingController();

  //An note: cho nay phan trang
  int currentPage = 1;
  final int limit = 10;
  final isLoadingMore = false.obs;
  bool hasMore = true;

  //An note: cho nay xu ly cart cho product controller
  final tempQuantity = 1.obs;
  final tempCartList = <CartModel>[].obs;
  final RealCartList = <CartModel>[].obs;
  final tempCartDeleteList = <int>[].obs;

  //xu ly bool isEdit -> bị rebuild khi khai báo ở eidtaddpage -> khi unfocut nhân submit

  @override
  void onInit() {
    super.onInit();
    loadProduct();
  }

  @override
  void onClose() {
    searchProduct.dispose();
    super.onClose();
  }

  Future<void> loadProduct() async {
    try {
      errorMessage.value = "";
      isLoading.value = true;
      currentPage = 1;
      hasMore = true;
      final (result, paging) = await _repo.loadProduct(
        page: currentPage,
        limit: 10,
        categoryId: filterSelectedCategory.value?.id,
      );
      products.assignAll(result);
      applyFilter();
      if (paging != null && products.length >= paging.count) {
        hasMore = false;
      }
    } on DioException catch (e) {
      print("Lỗi xuất hiện là $e");
      if (e.response == null) {
        errorMessage.value = "Không có danh sách sản phẩm";
      }
      errorMessage.value = e.toString().replaceAll("Exception", "");
      Get.snackbar(
        "Lỗi Server",
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreProduct() async {
    if (isLoading.value || isLoadingMore.value || !hasMore) return;
    try {
      isLoadingMore.value = true;
      currentPage++;
      final (result, paging) = await _repo.loadProduct(
        page: currentPage,
        limit: 10,
        categoryId: filterSelectedCategory.value?.id,
      );
      if (result.isEmpty) {
        hasMore = false;
      } else {
        products.addAll(result);
        applyFilter();
        if (paging != null && products.length >= paging.count) {
          hasMore = false;
        }
      }
    } catch (e) {
      currentPage--;
    } finally {
      isLoadingMore.value = false;
    }
  }

  void onSelectFilterCategory(CategoryModel? category) {
    filterSelectedCategory.value = category;
    loadProduct();
  }

  Future<void> deleteProduct(int id) async {
    try {
      isLoading.value = true;
      await _repo.deleteProduct(id);
      await loadProduct();
      tempCartList.removeWhere((item) => item.id == id);
      tempCartList.refresh();
      RealCartList.removeWhere((item) => item.id == id);
      RealCartList.refresh();
      if (!tempCartDeleteList.contains(id)) {
        tempCartDeleteList.add(id);
      }
      Get.snackbar("Thông báo", "Xóa sản phẩm thành công");
    } catch (e) {
      Get.snackbar("Thông báo", "Xóa sản phẩm thất bại: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void applyFilter() {
    List<ProductModel> result = List.from(products);
    if (filterSelectedCategory.value != null) {
      result = result
          .where((e) => e.category?.id == filterSelectedCategory.value!.id)
          .toList();
    }
    final query = searchProduct.text.trim().toLowerCase();
    if (query.isNotEmpty) {
      result = result.where((e) {
        final nameMatch = e.name.toLowerCase().contains(query);
        final codeMatch = e.code.toLowerCase().contains(query);
        return nameMatch || codeMatch;
      }).toList();
    }

    filteredProducts.assignAll(result);
  }

  void onSearchChanged(String query) {
    applyFilter();
  }

  void clearSearch() {
    searchProduct.clear();
    applyFilter();
  }

  int get totalItem {
    final Set<int> uniqueItemIds = {};
    for (var item in tempCartList) {
      uniqueItemIds.add(item.id);
    }
    for (var item in RealCartList) {
      uniqueItemIds.add(item.id);
    }
    return uniqueItemIds.length;
  }

  void addProductToCart(ProductModel product, int quantity) {
    if (quantity <= 0) return;
    final remainingStock = realCanAddQuantity(product);

    if (product.stock <= 0) {
      Get.snackbar(
        "Không thể thêm",
        "Sản phẩm \"${product.name}\" đã hết hàng",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    if (remainingStock <= 0) {
      Get.snackbar(
        "Đã đạt giới hạn",
        "Bạn đã thêm tối đa số lượng trong kho (${product.stock}) vào giỏ hàng!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF9800),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final int actualQuantity = quantity > remainingStock
        ? remainingStock
        : quantity;

    final index = tempCartList.indexWhere((item) => item.id == product.id);
    if (index >= 0) {
      tempCartList[index].count += actualQuantity;
    } else {
      tempCartList.add(
        CartModel(
          id: product.id,
          name: product.name,
          code: product.code,
          price: product.price,
          stock: product.stock,
          linkImage: product.linkImage,
          description: product.description,
          count: actualQuantity,
        ),
      );
    }
    tempCartList.refresh();

    if (quantity > remainingStock) {
      Get.snackbar(
        "Đã giới hạn số lượng",
        "Chỉ thêm được $actualQuantity/$quantity sản phẩm (tồn kho: ${product.stock})",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF9800),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
    } else {
      Get.snackbar(
        "Thành công",
        "Đã thêm ${product.name} (x$actualQuantity) vào giỏ hàng",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4CAF50),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
    }
  }

  void resetQuantity() {
    tempQuantity.value = 1;
  }

  void increaseQuantity(ProductModel product) {
    final remainingStock = realCanAddQuantity(product);
    if (remainingStock <= 0) {
      Get.snackbar(
        "Đã đạt giới hạn",
        "Bạn đã thêm tối đa số lượng trong kho (${product.stock}) vào giỏ hàng!",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (tempQuantity.value < remainingStock) {
      tempQuantity.value++;
    } else {
      Get.snackbar(
        "Đã đạt giới hạn",
        "Chỉ có thể thêm tối đa $remainingStock sản phẩm nữa",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void decreaseQuantity() {
    if (tempQuantity.value > 1) {
      tempQuantity.value--;
    }
  }

  void updateCartFromBack(dynamic result) {
    if (result != null && result is List<CartModel>) {
      RealCartList.assignAll(result);
      RealCartList.refresh();
    }
  }

  int getQuantityFromRealCart(int productId) {
    final index = RealCartList.indexWhere((item) => item.id == productId);
    return index >= 0 ? RealCartList[index].count : 0;
  }

  int realCanAddQuantity(ProductModel product) {
    final tempIndex = tempCartList.indexWhere((item) => item.id == product.id);
    final int tempCount = tempIndex >= 0 ? tempCartList[tempIndex].count : 0;
    final int cartCount = getQuantityFromRealCart(product.id);
    final int realCanAdd = product.stock - (tempCount + cartCount);
    return realCanAdd;
  }

  handleCategoryArgument() {
    final dynamic args = Get.arguments;
    if (args is Map && args.containsKey('categories')) {
      final list = (args['categories'] as List?)?.cast<CategoryModel>();
      if (list != null) {
        categories.assignAll(list);
      }
    }
  }
}
