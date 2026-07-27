import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/core/network/storage/token_storage.dart';
import 'package:mvcgetx/modules/auth/models/auth_model.dart';

abstract class IAuthRepository {
  Future<AuthModel> login({required String username, required String password});
  bool isUserLoggedIn();
  Future<void> logout();
}

class AuthRepositoryImpl implements IAuthRepository {
  final BaseApiService _apiService;
  final ITokenStorage tokenStorage;
  AuthRepositoryImpl({required this._apiService, required this.tokenStorage});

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
      await tokenStorage.saveToken(token);
      print("Đã lưu token thành công");
    }
    return authModel;
  }

  @override
  bool isUserLoggedIn() {
    final token = tokenStorage.getToken();
    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> logout() async {
    await tokenStorage.deleteToken();
  }
}
