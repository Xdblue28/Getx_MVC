import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';

abstract class ICategoryRepository {
  Future<List<CategoryModel>> getCategory();
  Future<void> CreateCategory(CategoryModel category);
  Future<void> DeleteCategory(int id);
}

class CategoryRepositoryImpl implements ICategoryRepository {
  final BaseApiService _apiService;
  CategoryRepositoryImpl(this._apiService);

  @override
  Future<List<CategoryModel>> getCategory() async {
    final response = await _apiService.getService(path: 'categories');
    final data = response['data'];
    final result = <CategoryModel>[];
    for (var category in data) {
      result.add(CategoryModel.fromJson(category as Map<String, dynamic>));
    }
    return result;
  }

  @override
  Future<int> CreateCategory(CategoryModel category) async {
    try {
      final response = await _apiService.postService<int>(
        path: 'categories',
        data: {'id': 0, 'status': 1, 'name': category.name},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> DeleteCategory(int id) async {
    try {
      final response = await _apiService.deleteService<bool>(
        path: 'categories/$id',
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Future<List<CategoryModel>> getCategory() async {
  //   try {
  //     final response = await apiClient.dio.get('categories');
  //     if (response.statusCode == 200) {
  //       if (response.data == null || response.data['data'] == null) {
  //         throw Exception(
  //           "API trả về 200 nhưng không tìm thấy key 'data'. Dữ liệu thực tế: ${response.data}",
  //         );
  //       }
  //       print(
  //         "[data source]: Đã lấy thành công category api và đúc model thành công",
  //       );
  //       print(response.data);
  //       final data = response.data['data'];
  //       final result = <CategoryModel>[];
  //       for (var item in data) {
  //         result.add(CategoryModel.fromJson(item as Map<String, dynamic>));
  //       }
  //       return result;
  //     } else {
  //       throw Exception("Mã lỗi: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     print(" Lỗi hệ thống $e get  category");
  //     rethrow;
  //   }
  // }
}
