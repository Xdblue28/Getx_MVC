import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';

abstract class IProductRepository {
  Future<List<ProductModel>> loadProduct();
  Future<void> createProduct(ProductModel product);
  Future<void> deleteProduct(int id);
  Future<void> editProduct(ProductModel product);
}

class ProductRepositoryImpl implements IProductRepository {
  final BaseApiService _apiService;
  ProductRepositoryImpl(this._apiService);

  // Future<List<ProductModel>> loadProduct() async {
  //   try {
  //     final response = await apiClient.dio.get('products');
  //     if (response.statusCode == 200) {
  //       if (response.data == null && response.data['data'] == null) {
  //         throw Exception("Api 200 nhưng null hoặc rỗng");
  //       }
  //       print("gọi Api loadproduct thành công code: 200");
  //       final data = response.data['data'];
  //       final result = <ProductModel>[];
  //       for (var product in data) {
  //         result.add(ProductModel.fromJson(product as Map<String, dynamic>));
  //       }
  //       return result;
  //     } else {
  //       print("có lỗi ở gọi api");
  //       throw Exception("Lỗi: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
  @override
  Future<List<ProductModel>> loadProduct() async {
    final response = await _apiService.getService(path: 'products');
    // final dynamic response = null;
    final data = response['data'];
    final result = <ProductModel>[];
    for (var product in data) {
      result.add(ProductModel.fromJson(product as Map<String, dynamic>));
    }
    return result;
  }

  // @override
  // Future<void> createProduct(ProductModel product) async {
  //   try {
  //     final response = await apiClient.dio.post(
  //       'products',
  //       data: {
  //         'name': product.name,
  //         'code': product.code,
  //         'price': product.price,
  //         'stock': product.stock,
  //         'description': product.description,
  //         'image': product.linkImage,
  //         'category_id': product.category?.id,
  //       },
  //     );
  //     if (response.statusCode == 200) {
  //       print("api tạo sản phẩm thành công");
  //     } else {
  //       throw Exception("Tạo sản phẩm thất bại rồi ông giáo ạ");
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  @override
  Future<void> createProduct(ProductModel product) async {
    await _apiService.postService(
      path: 'products',
      data: {
        'name': product.name,
        'code': product.code,
        'price': product.price,
        'stock': product.stock,
        'description': product.description,
        'image': product.linkImage,
        'category_id': product.category?.id,
      },
    );
  }

  // @override
  // Future<void> deleteProduct(int id) async {
  //   try {
  //     final response = await apiClient.dio.delete('products/$id');
  //     if (response.statusCode == 200) {
  //       print("api xóa sản phẩm thành công");
  //     } else {
  //       throw Exception("Mã lỗi: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
  @override
  Future<void> deleteProduct(int id) async {
    await _apiService.deleteService(path: 'products/$id');
  }

  // @override
  // Future<void> editProduct(ProductModel product) async {
  //   try {
  //     final respone = await apiClient.dio.put(
  //       'products/${product.id}',
  //       data: {
  //         'name': product.name,
  //         'code': product.code,
  //         'price': product.price,
  //         'stock': product.stock,
  //         'description': product.description,
  //         'image': product.linkImage,
  //         'category_id': product.category?.id,
  //       },
  //     );
  //     if (respone.statusCode == 200) {
  //       print("Chỉnh sửa sản phẩm thành công");
  //     } else {
  //       throw Exception("Mã lỗi: ${respone.statusCode}");
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  @override
  Future<void> editProduct(ProductModel product) async {
    await _apiService.putService(
      path: 'products/${product.id}',
      data: {
        'name': product.name,
        'code': product.code,
        'price': product.price,
        'stock': product.stock,
        'description': product.description,
        'image': product.linkImage,
        'category_id': product.category?.id,
      },
    );
  }
}
