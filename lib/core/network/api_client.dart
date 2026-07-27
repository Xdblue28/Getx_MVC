import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:mvcgetx/core/network/storage/token_storage.dart';
import 'package:mvcgetx/modules/routes/name_route.dart';

class ApiClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2:1997/api/v1/',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  Dio get dio => _dio;
  final ITokenStorage _iTokenStorage;
  ApiClient({required this._iTokenStorage}) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final String? accessToken = _iTokenStorage.getToken();
          if (accessToken != null && accessToken.isNotEmpty) {
            options.headers['authorization'] = 'Bearer $accessToken';
            print("Đính token vào đầu thành công");
          } else {
            print("access token rỗng nên chạy đi lấy bỏ vào");
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401) {
            print("Api hết hạn");
            await _iTokenStorage.deleteToken();
            Get.offAllNamed(NameRoute.login);
            Get.snackbar(
              "Thông báo",
              "Phiên đăng nhập đã hết hạn",
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 3),
            );
          }
          return handler.next(e);
        },
      ),
    );
  }
}
