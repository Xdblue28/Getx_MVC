import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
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
  final hiveCartCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadProduct();
    refreshHiveCartCount();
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

  //logic cho temp cart
  int get totalItem => hiveCartCount.value + tempCartList.length;

  void refreshHiveCartCount() {
    try {
      final box = Hive.box('cart_Box');
      final List<dynamic> rawList = box.get('cart_items', defaultValue: []);
      hiveCartCount.value = rawList.length;
    } catch (e) {
      hiveCartCount.value = 0;
    }
  }

  void addProductToCart(ProductModel product, int quantity) {
    if (quantity <= 0) return;
    if (product.stock <= 0) {
      Get.snackbar(
        "Không thể thêm",
        "Sản phẩm ${product.name} đã hết hàng",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
      return;
    }
    final index = tempCartList.indexWhere((item) => item.id == product.id);
    if (index >= 0) {
      final currentCount = tempCartList[index].count;
      final newCount = currentCount + quantity;
      tempCartList.refresh();
      if (newCount > product.stock) {
        Get.snackbar(
          "Vuợt tồn kho",
          "Số lượng vượt quá tồn khi (Còn ${product.stock})",
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      tempCartList[index].count = newCount;
    } else {
      if (quantity > product.stock) {
        Get.snackbar(
          "Vuợt tồn kho",
          "Số lượng vượt quá tồn khi (Còn ${product.stock})",
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      tempCartList.add(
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
      // print(
      //   "danh sach sau khi them la: ${tempCartList.map((e) => '${e.name} (x${e.count})').toList()}",
      // );
    }
  }

  void resetQuantity() {
    tempQuantity.value = 1;
  }

  void increaseQuantity(int stock) {
    if (tempQuantity.value < stock) {
      tempQuantity.value++;
    } else {
      Get.snackbar(
        "Đã đạt giới hạn",
        "Số lượng tồn kho không đủ: $stock",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void decreaseQuantity() {
    if (tempQuantity.value > 1) {
      tempQuantity.value--;
    }
  }
}
