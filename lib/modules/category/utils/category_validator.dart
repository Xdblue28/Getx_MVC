import 'package:mvcgetx/modules/category/models/category_model.dart';

class CategoryValidator {
  static String? checkName(String? value, List<CategoryModel> categories) {
    if (value == null || value.trim().isEmpty) {
      return "Vui lòng điền tên danh mục";
    }
    final inputName = value.trim().toLowerCase();
    final isExist = categories.any(
      (category) => category.name.trim().toLowerCase() == inputName,
    );
    if (isExist) {
      return "Danh mục đã tồn tại. Vui lòng đặt tên khác";
    }
    return null;
  }
}
