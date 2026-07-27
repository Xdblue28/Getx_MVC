import 'package:dio/dio.dart';
import 'package:mvcgetx/core/network/api_client.dart';

class BaseApiService {
  final ApiClient apiClient;
  BaseApiService({required this.apiClient});
  Future<T> getService<T>({
    required String path,
    Map<String, dynamic>? queryParamenters,
  }) async {
    try {
      final response = await apiClient.dio.get(
        path,
        queryParameters: queryParamenters,
      );
      // final mockNullResponse = Response(
      //   requestOptions: RequestOptions(path: ''),
      //   statusCode: 200,
      //   data: null, // Cố tình truyền null ở đây
      // );
      return _handleApi<T>(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<T> postService<T>({
    required String path,
    required Map<String, dynamic>? data,
  }) async {
    try {
      final response = await apiClient.dio.post(path, data: data);
      return _handleApi<T>(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> deleteService<T>({required String path}) async {
    try {
      final response = await apiClient.dio.delete(path);
      return _handleApi(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> putService<T>({
    required String path,
    required Map<String, dynamic>? data,
  }) async {
    try {
      final response = await apiClient.dio.put(path, data: data);
      return _handleApi(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  T _handleApi<T>(Response? response) {
    if (response == null || response.data == null) {
      throw Exception(
        'Server không trả về dữ liệu (Response null): ${response?.statusCode}.',
      );
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data as T;
    } else {
      throw Exception("Lỗi status code: ${response.statusCode}");
    }
  }

  Exception _handleDioError(DioException e) {
    String message = "Lỗi kết nối Server";
    if (e.response != null) {
      final responseData = e.response?.data;
      if (responseData is Map && responseData.containsKey('message')) {
        message = responseData['message'].toString();
      } else if (responseData is String && responseData.isNotEmpty) {
        message = responseData;
      } else if (responseData is List && responseData.isNotEmpty) {
        message = responseData.first.toString();
      } else {
        message = "Lỗi HTTP: ${e.response?.statusCode}";
      }
    } else {
      message = e.message ?? "Không thể kết nối đến máy chủ";
    }

    return Exception(message);
  }
}
