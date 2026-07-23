class CartModel {
  final int id;
  final String name;
  final String code;
  final double price;
  final int stock;
  final String linkImage;
  final String description;
  int count;

  CartModel({
    required this.id,
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
    required this.linkImage,
    required this.description,
    required this.count,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'price': price,
      'stock': stock,
      'linkImage': linkImage,
      'description': description,
      'count': count,
    };
  }

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      code: json['code'] as String? ?? '',
      price: (json['price'] as num? ?? 0).toDouble(),
      stock: json['stock'] as int? ?? 0,
      linkImage: json['linkImage'] as String? ?? '',
      description: json['description'] as String? ?? '',
      count: json['count'] as int? ?? 1,
    );
  }
}
