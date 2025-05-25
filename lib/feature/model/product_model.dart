class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double discountPercentage; // جديد
  final double rating; // جديد
  final int stock; // جديد
  final String brand; // جديد
  final String category; // تغيير من Category إلى String
  final String thumbnail; // جديد
  final List<String> images;
  bool isFavorite;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
    this.isFavorite = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? 'No description',
      price: json['price'].toDouble(),
      discountPercentage: json['discountPercentage']?.toDouble() ?? 0.0,
      rating: json['rating']?.toDouble() ?? 0.0,
      stock: json['stock'] ?? 0,
      brand: json['brand'] ?? 'No brand',
      category: json['category'] ?? 'Uncategorized',
      thumbnail: json['thumbnail'] ?? '',
      images: List<String>.from(json['images'] ?? []), // تجنب null
    );
  }

  get quantity => null;
}
