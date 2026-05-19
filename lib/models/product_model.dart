class Product {
  final String id;
  final String name;
  final int price;
  final String category;
  final String imageUrl;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.description,
  });

  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    return Product(
      id: id,
      name: data['name'] ?? '',
      price: data['price'] ?? 0,
      category: data['category'] ?? '',
      imageUrl: data['image'] ?? '',
      description: data['description'] ?? '',
    );
  }
}