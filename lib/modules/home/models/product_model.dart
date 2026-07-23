import 'package:mvcgetx/modules/category/models/category_model.dart';

class ProductModel {
  final int id;
  final int status;
  final DateTime create_At;
  final DateTime update_At;
  final String name;
  final String code;
  final double price;
  final int stock;
  final String description;
  final String linkImage;
  final CategoryModel? category;
  ProductModel({
    required this.id,
    required this.status,
    required this.create_At,
    required this.update_At,
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
    required this.description,
    required this.linkImage,
    this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int? ?? 0,
      status: json['status'] as int? ?? 0,
      create_At: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      update_At: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
      name: json['name'] as String? ?? '',
      code: json['code'] as String? ?? '',
      price: (json['price'] as num? ?? 0.0).toDouble(),
      stock: json['stock'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      linkImage: json['image'] as String? ?? '',
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'])
          : null,
    );
  }
}
