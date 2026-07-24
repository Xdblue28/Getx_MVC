import 'package:hive/hive.dart';
import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/modules/auth/models/auth_model.dart';

abstract class IAuthRepository {
  Future<AuthModel> login({required String username, required String password});
  Future<void> saveToken(String token);
  Future<void> deleteToken();
  dynamic getToken();
  bool isUserLoggedIn();
}

class AuthRepositoryImpl implements IAuthRepository {
  static const String _authBox = 'auth_Box';
  static const String _tokenKey = 'accessToken';
  final BaseApiService _apiService;
  AuthRepositoryImpl({required this._apiService});

  // Future<AuthModel> login({
  //   required String username,
  //   required String password,
  // }) async {
  //   try {
  //     //remote
  //     final response = await apiClient.dio.post(
  //       '/login',
  //       data: {'username': username, 'password': password},
  //     );
  //     print("Đã post Login thành công");
  //     final authModel = AuthModel.fromJson(response.data);

  //     //local
  //     final token = authModel.accessToken;
  //     if (token != null && token.isNotEmpty) {
  //       await saveToken(token);
  //       print("Đã lưu token thành công");
  //     }

  //     return authModel;
  //   } on DioException catch (e) {
  //     final messsage = e.response?.data['message'];
  //     throw Exception(messsage ?? "Đăng nhập thất bại");
  //   } catch (e, stackTrace) {
  //     print("Có lỗi ở: $stackTrace ");
  //     print("Lỗi là: ${e.toString()}");
  //     rethrow;
  //   }
  // }
  @override
  Future<AuthModel> login({
    required String username,
    required String password,
  }) async {
    final response = await _apiService.postService(
      path: '/login',
      data: {'username': username, 'password': password},
    );
    print("Đã post Login thành công");
    final authModel = AuthModel.fromJson(response);

    //local
    final token = authModel.accessToken;
    if (token != null && token.isNotEmpty) {
      await saveToken(token);
      print("Đã lưu token thành công");
    }
    return authModel;
  }

  @override
  Future<void> saveToken(String token) async {
    final tokenBox = await Hive.openBox(_authBox);
    await tokenBox.put(_tokenKey, token);
  }

  @override
  Future<void> deleteToken() async {
    final tokenBox = await Hive.openBox(_authBox);
    await tokenBox.delete(_tokenKey);
  }

  @override
  dynamic getToken() {
    final tokenBox = Hive.box(_authBox);
    return tokenBox.get(_tokenKey);
  }

  @override
  bool isUserLoggedIn() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }
}
