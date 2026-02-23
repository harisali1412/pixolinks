class Product {
  final String id;
  final String name;
  final String description;
  final String category;
  final double price;
  final double? discountPrice;
  final String imageUrl;
  final int stock;
  final bool isActive;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    this.discountPrice,
    required this.imageUrl,
    required this.stock,
    required this.isActive,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] as num).toDouble(),
      discountPrice: json['discount_price'] != null
          ? (json['discount_price'] as num).toDouble()
          : null,
      imageUrl: json['image_url'] ?? '',
      stock: json['stock'] ?? 0,
      isActive: json['is_active'] ?? true,
    );
  }
}