class ProductModel {
  final int id;
  final int categoryId;
  final String categoryName;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String? image;

  ProductModel({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    this.image,
  });

  // Fungsi untuk mengubah data JSON dari backend menjadi objek Dart
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      categoryId: json['category_id'],
      categoryName: json['category_name'] ?? 'Tanpa Kategori',
      name: json['name'],
      description: json['description'] ?? '',
      // Mengubah tipe data ke double agar aman saat harga berbentuk desimal
      price: double.parse(json['price'].toString()),
      stock: json['stock'] ?? 0,
      image: json['image'],
    );
  }
}