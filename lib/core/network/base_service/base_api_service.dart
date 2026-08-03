import 'package:dio/dio.dart';
import 'package:mvcgetx/core/network/api_client.dart';

// class AppException implements Exception {
//   final String message;
//   final int? statusCode;
//   final String? errorCode;
//   AppException(this.message, {this.statusCode, this.errorCode});
// }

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

  Future<T> deleteService<T>({required String path}) async {
    try {
      final response = await apiClient.dio.delete(path);
      return _handleApi<T>(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<T> putService<T>({
    required String path,
    required Map<String, dynamic>? data,
  }) async {
    try {
      final response = await apiClient.dio.put(path, data: data);
      return _handleApi<T>(response);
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
      final rawData = response.data;
      if (T == int) {
        if (rawData is Map) {
          final value = rawData['data'];
          if (value is num) {
            return value.toInt() as T;
          }
          if (value is String) {
            final parsedInt = int.tryParse(value);
            if (parsedInt != null) return parsedInt as T;
          }
        }
        throw Exception("Lỗi: Api trả về sai định dạng");
      }
      if (T == bool) {
        if (rawData is Map) {
          final value = rawData['data'];
          if (value is bool) {
            return value as T;
          }
        }
        throw Exception("Lỗi: Api trả về sai định dạng");
      }
      print("Kieu dữ liệu T mong muốn: $T");
      print("Kieu dữ liệu thuc tế Server trả về: ${rawData.runtimeType}");
      print("Giá trị thực tế: $rawData");
      // if(T == dynamic) {
      //   if()
      // }
      return rawData as T;
    } else {
      throw Exception("Lỗi status code: ${response.statusCode}");
    }
  }

  Exception _handleDioError(DioException e) {
    String message = "Lỗi kết nối Server";
    // int? statusCode = e.response?.statusCode;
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
      // switch (e.type) {
      //   case DioExceptionType.connectionTimeout:
      //   case DioExceptionType.sendTimeout:
      //   case DioExceptionType.receiveTimeout:
      //     message = "Thời gian kết nối hết hạn, vui lòng kết nối lại mạng";
      //     break;
      //   case DioExceptionType.connectionError:
      //     message = "Không có kết nối Internet";
      //     break;
      //   default:
      //     message = "Lỗi khác";
      //     break;
      // }
      throw Exception("Vui lòng kiểm tra lại kết nối mạng");
    }
    // return AppException(message, statusCode: statusCode);
    return Exception(message);
  }
}
