import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/state_manager.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';
import 'package:mvcgetx/modules/category/repositories/category_repository.dart';

class CategoryController extends GetxController {
  final ICategoryRepository _cateRepo;
  CategoryController(this._cateRepo);

  final categories = <CategoryModel>[].obs;
  final isLoading = false.obs;
  final nameCategoryController = TextEditingController();
  @override
  void onInit() {
    super.onInit();
    loadCategory();
  }

  Future<void> loadCategory() async {
    try {
      isLoading.value = true;
      final result = await _cateRepo.getCategory();
      categories.assignAll(result);
    } catch (e) {
      print("Lỗi load category: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> createCategory() async {
    final nameCategory = nameCategoryController.text.trim();
    try {
      isLoading.value = true;
      final newCategory = CategoryModel(id: 0, status: 1, name: nameCategory);
      await _cateRepo.CreateCategory(newCategory);
      nameCategoryController.clear();
      await loadCategory();
      Get.showSnackbar(
        GetSnackBar(
          title: 'Thành công',
          message: 'Thêm danh mục thành công',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color.fromARGB(255, 86, 185, 89),
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
        ),
      );
      return true;
    } catch (e) {
      Get.showSnackbar(
        GetSnackBar(
          title: "Thêm category thất bại",
          message: e.toString().replaceAll("Exception:", ""),
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
        ),
      );

      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteCategory(int id) async {
    try {
      isLoading.value = true;
      await _cateRepo.DeleteCategory(id);
      categories.removeWhere((item) => item.id == id);
      categories.refresh();
      Get.showSnackbar(
        GetSnackBar(
          title: 'Thành công',
          message: 'danh mục thành công',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color.fromARGB(255, 86, 185, 89),
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
        ),
      );
    } catch (e) {
      // print("Lỗi xóa danh mục: $e");
      Get.showSnackbar(
        GetSnackBar(
          title: "Xóa category thất bại",
          message: e.toString().replaceAll("Exception:", ""),
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
