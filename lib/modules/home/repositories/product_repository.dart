import 'package:mvcgetx/core/network/api_client.dart';
import 'package:mvcgetx/modules/home/models/product_model.dart';

class ProductRepository {
  Future<List<ProductModel>> loadProduct() async {
    try {
      final response = await apiClient.dio.get('products');
      if (response.statusCode == 200) {
        if (response.data == null && response.data['data'] == null) {
          throw Exception("Api 200 nhưng null hoặc rỗng");
        }
        print("gọi Api loadproduct thành công code: 200");
        final data = response.data['data'];
        final result = <ProductModel>[];
        for (var product in data) {
          result.add(ProductModel.fromJson(product as Map<String, dynamic>));
        }
        return result;
      } else {
        print("có lỗi ở gọi api");
        throw Exception("Lỗi: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> createProduct(ProductModel product) async {
    try {
      final response = await apiClient.dio.post(
        'products',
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
      if (response.statusCode == 200) {
        print("api tạo sản phẩm thành công");
      } else {
        throw Exception("Tạo sản phẩm thất bại rồi ông giáo ạ");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      final response = await apiClient.dio.delete('products/$id');
      if (response.statusCode == 200) {
        print("api xóa sản phẩm thành công");
      } else {
        throw Exception("Mã lỗi: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> editProduct(ProductModel product) async {
    try {
      final respone = await apiClient.dio.put(
        'products/${product.id}',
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
      if (respone.statusCode == 200) {
        print("Chỉnh sửa sản phẩm thành công");
      } else {
        throw Exception("Mã lỗi: ${respone.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  // Future<List<ProductModel>> searchProduct() async {
  //   try {

  //   }catch
  // }
}
