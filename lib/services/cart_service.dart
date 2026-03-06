import 'package:flutter/foundation.dart';

import '../models/cart_item_model.dart';
import '../models/flower_model.dart';

class CartService {
  CartService._();

  static final CartService instance = CartService._();

  final ValueNotifier<List<CartItem>> cartItems = ValueNotifier<List<CartItem>>([]);

  int get totalProducts {
    return cartItems.value.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalAmount {
    return cartItems.value.fold(0, (sum, item) => sum + item.totalPrice);
  }

  void addToCart(Flower flower, int quantity) {
    if (quantity <= 0) return;

    final items = [...cartItems.value];
    final index = items.indexWhere((item) => item.flower.id == flower.id);

    if (index >= 0) {
      final current = items[index];
      items[index] = current.copyWith(quantity: current.quantity + quantity);
    } else {
      items.add(CartItem(flower: flower, quantity: quantity));
    }

    cartItems.value = items;
  }

  void clearCart() {
    cartItems.value = [];
  }
}
