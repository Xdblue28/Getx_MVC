import 'package:flutter/material.dart';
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
      return true;
    } catch (e) {
      print("Lỗi tạo danh mục: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteCategory(int id) async {
    try {
      isLoading.value = true;
      await _cateRepo.DeleteCategory(id);
    } catch (e) {
      print("Lỗi xóa danh mục: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
