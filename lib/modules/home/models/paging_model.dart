class PagingModel {
  final int page;
  final int limit;
  final int count;

  PagingModel({required this.page, required this.limit, required this.count});

  factory PagingModel.fromJson(Map<String, dynamic> json) {
    return PagingModel(
      page: json['page'] as int? ?? 1,
      limit: json['limit'] as int? ?? 10,
      count: json['count'] as int? ?? 0,
    );
  }
}
