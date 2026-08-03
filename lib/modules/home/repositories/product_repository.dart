import 'package:mvcgetx/core/network/base_service/base_api_service.dart';
import 'package:mvcgetx/modules/home/models/paging_model.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';

abstract class IProductRepository {
  Future<(List<ProductModel>, PagingModel?)> loadProduct({
    int page = 1,
    int limit = 10,
    required int? categoryId,
  });
  Future<int> createProduct(ProductModel product);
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
  Future<(List<ProductModel>, PagingModel?)> loadProduct({
    int page = 1,
    int limit = 10,
    required int? categoryId,
  }) async {
    final query = {'page': page, 'limit': limit};
    if (categoryId != null) {
      query['category_id'] = categoryId;
    }
    final response = await _apiService.getService(
      path: 'products',
      queryParamenters: query,
    );

    final products = response['data'] != null
        ? (response['data'] as List)
              .map<ProductModel>(
                (item) => ProductModel.fromJson(item as Map<String, dynamic>),
              )
              .toList()
        : <ProductModel>[];

    final pageData = response['page'] != null
        ? PagingModel.fromJson(response as Map<String, dynamic>)
        : null;
    return (products, pageData);
  }

  @override
  Future<int> createProduct(ProductModel product) async {
    try {
      final int response = await _apiService.postService<int>(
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
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> deleteProduct(int id) async {
    try {
      final bool response = await _apiService.deleteService<bool>(
        path: 'products/$id',
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> editProduct(ProductModel product) async {
    try {
      final response = await _apiService.putService<bool>(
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
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
