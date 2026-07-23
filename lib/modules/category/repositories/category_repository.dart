import 'package:mvcgetx/core/network/api_client.dart';
import 'package:mvcgetx/modules/category/models/category_model.dart';

class CategoryRepository {
  Future<List<CategoryModel>> getCategory() async {
    try {
      final response = await apiClient.dio.get('categories');
      if (response.statusCode == 200) {
        if (response.data == null || response.data['data'] == null) {
          throw Exception(
            "API trả về 200 nhưng không tìm thấy key 'data'. Dữ liệu thực tế: ${response.data}",
          );
        }
        print(
          "[data source]: Đã lấy thành công sản phẩm api và đúc model thành công",
        );
        print(response.data);
        final data = response.data['data'];
        final result = <CategoryModel>[];
        for (var item in data) {
          result.add(CategoryModel.fromJson(item as Map<String, dynamic>));
        }
        return result;
      } else {
        throw Exception("Mã lỗi: ${response.statusCode}");
      }
    } catch (e) {
      print(" Lỗi hệ thống $e get  category");
      rethrow;
    }
  }
}
