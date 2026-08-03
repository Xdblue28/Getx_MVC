import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvcgetx/modules/cart/controllers/cart_controller.dart';
import 'package:mvcgetx/modules/category/controllers/category_controller.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';
import 'package:mvcgetx/modules/home/repositories/product_repository.dart';

class ProductController extends GetxController {
  final IProductRepository _repo;
  ProductController({required this._repo});

  final CategoryController categoryController = Get.find<CategoryController>();
  final CartController cartController = Get.find<CartController>();
  List<CategoryModel> get categories => categoryController.categories;

  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = "".obs;

  final filterSelectedCategory = Rxn<CategoryModel>();
  final formSelectedCategory = Rxn<CategoryModel>();
  final selectedStatus = 1.obs;

  final searchProduct = TextEditingController();

  int currentPage = 1;
  final int limit = 10;
  final isLoadingMore = false.obs;
  bool hasMore = true;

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
}
