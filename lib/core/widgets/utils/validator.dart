class Validator {
  static bool checkValid(String? input) {
    if (input == null) return false;
    final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]+$');
    return regex.hasMatch(input);
  }

  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Không được phép để trống ô nhập';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mật khẩu không được để trống';
    }
    if (value != null && value.length <= 5) {
      return 'Mật khẩu phải lớn hơn 5 ký tự';
    }
    if (value != null && value.contains(' ')) {
      return 'Mật khẩu không được chứa khoảng trắng';
    }
    return null;
  }

  static String? validateProductName(String? value) {
    if (value == null || value.isEmpty) {
      return "Tên sản phẩm không được để trống";
    }
    return null;
  }

  static String? validateProductCode(String? value) {
    if (value == null || value.isEmpty) {
      return "Code sản phẩm không được để trống";
    }
    if (Validator.checkValid(value)) {
      return null;
    }
    return "Code sản phẩm không hợp lệ phải có đủ chữ và số";
  }

  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Giá không được để trống';
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Giá phải là số hợp lệ';
    }
    if (number <= 0) {
      return 'Giá phải lớn hơn 0';
    }
    return null;
  }

  static String? validateStock(String? value) {
    if (value == null || value.isEmpty) {
      return "Số lượng không được để trống";
    }
    final number = int.tryParse(value);
    if (number == null) {
      return 'Số lượng không hợp lệ';
    }
    if (number <= 0) {
      return 'Số lượng không được bé hơn 0';
    }
    return null;
  }

  static String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return "Mô tả sản phẩm không được để trống";
    }
    return null;
  }

  static String? validateImageLink(String? value) {
    if (value == null || value.isEmpty) {
      return "Link ảnh không được để trống";
    }
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasScheme) {
      return "Link ảnh không hợp lệ";
    }
    return null;
  }

  static String? validateCategory(dynamic value) {
    if (value == null) {
      return "Vui lòng chọn danh mục";
    }
    return null;
  }
}
