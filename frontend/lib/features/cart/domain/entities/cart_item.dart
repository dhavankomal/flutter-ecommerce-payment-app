
class CartItem {
  final String productId;
  final String name;
  final double price;
  final int quantity;
  final String category;

  const CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.category,
  });

  // Calculate total price for this cart item.
  double get totalPrice => price * quantity;

  // Create a new CartItem with updated quantity.
  CartItem copyWith({
    int? quantity,
  }) {
    return CartItem(
      productId: productId,
      name: name,
      price: price,
      quantity: quantity ?? this.quantity,
      category: category,
    );
  }
}
