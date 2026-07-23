import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:mvcgetx/core/network/api_client.dart';
import 'package:mvcgetx/modules/auth/models/auth_model.dart';

class AuthRepository {
  static const String _authBox = 'auth_Box';
  static const String _tokenKey = 'accessToken';

  Future<AuthModel> login({
    required String username,
    required String password,
  }) async {
    try {
      //remote
      final response = await apiClient.dio.post(
        '/login',
        data: {'username': username, 'password': password},
      );
      print("Đã post Login thành công");
      final authModel = AuthModel.fromJson(response.data);

      //local
      final token = authModel.accessToken;
      if (token != null && token.isNotEmpty) {
        await saveToken(token);
        print("Đã lưu token thành công");
      }

      return authModel;
    } on DioException catch (e) {
      final messsage = e.response?.data['message'];
      throw Exception(messsage ?? "Đăng nhập thất bại");
    } catch (e, stackTrace) {
      print("Có lỗi ở: $stackTrace ");
      print("Lỗi là: ${e.toString()}");
      rethrow;
    }
  }

  Future<void> saveToken(String token) async {
    final tokenBox = await Hive.openBox(_authBox);
    await tokenBox.put(_tokenKey, token);
  }

  Future<void> deleteToken() async {
    final tokenBox = await Hive.openBox(_authBox);
    await tokenBox.delete(_tokenKey);
  }

  dynamic getToken() {
    final tokenBox = Hive.box(_authBox);
    return tokenBox.get(_tokenKey);
  }

  bool isUserLoggedIn() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }
}
