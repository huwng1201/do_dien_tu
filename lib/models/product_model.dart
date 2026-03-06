class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail; // DummyJSON dùng 'thumbnail' cho ảnh đại diện sản phẩm

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
  });

  // Factory map dữ liệu từ JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Tên sản phẩm trống',
      description: json['description'] ?? 'Không có mô tả',
      price: (json['price'] ?? 0).toDouble(),
      thumbnail: json['thumbnail'] ?? 'https://via.placeholder.com/150',
    );
  }
}