
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/cart_item.dart';

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    return [];
  }

  // Add product to cart
  void addToCart({
    required String productId,
    required String name,
    required double price,
    required String category,
  }) {
    final existingIndex = state.indexWhere(
      (item) => item.productId == productId,
    );

    if (existingIndex != -1) {
      final updatedCart = [...state];

      updatedCart[existingIndex] = updatedCart[existingIndex].copyWith(
        quantity: updatedCart[existingIndex].quantity + 1,
      );

      state = updatedCart;
    } else {
      state = [
        ...state,
        CartItem(
          productId: productId,
          name: name,
          price: price,
          quantity: 1,
          category: category,
        ),
      ];
    }
  }

  // Increase product quantity
  void increaseQuantity(String productId) {
    state = [
      for (final item in state)
        if (item.productId == productId)
          item.copyWith(quantity: item.quantity + 1)
        else
          item,
    ];
  }

  // Decrease product quantity
  void decreaseQuantity(String productId) {
    state = [
      for (final item in state)
        if (item.productId == productId && item.quantity > 1)
          item.copyWith(quantity: item.quantity - 1)
        else
          item,
    ];
  }

  // Remove product from cart
  void removeFromCart(String productId) {
    state = state
        .where((item) => item.productId != productId)
        .toList();
  }

  // Clear entire cart
  void clearCart() {
    state = [];
  }
}

// Main cart provider
final cartProvider =
    NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

// Total number of products including quantities
final cartCountProvider = Provider<int>((ref) {
  final cartItems = ref.watch(cartProvider);

  return cartItems.fold(
    0,
    (total, item) => total + item.quantity,
  );
});

// Total cart amount
final cartTotalProvider = Provider<double>((ref) {
  final cartItems = ref.watch(cartProvider);

  return cartItems.fold(
    0.0,
    (total, item) => total + item.totalPrice,
  );
});

// Number of distinct products
final uniqueCartItemsProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).length;
});
