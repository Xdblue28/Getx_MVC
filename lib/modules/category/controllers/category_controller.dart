import 'package:get/state_manager.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';
import 'package:mvcgetx/modules/category/repositories/category_repository.dart';

class CategoryController extends GetxController {
  final ICategoryRepository _cateRepo;
  CategoryController(this._cateRepo);

  final categories = <CategoryModel>[].obs;
  final isLoading = false.obs;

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
}
