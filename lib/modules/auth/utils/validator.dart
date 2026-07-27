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
}
