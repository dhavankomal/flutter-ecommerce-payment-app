class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final double oldPrice;
  final String description;
  final String imageUrl;
  final bool isAvailable;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.oldPrice,
    required this.description,
    required this.imageUrl,
    required this.isAvailable,
  });
}