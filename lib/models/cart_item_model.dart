import 'flower_model.dart';

class CartItem {
  const CartItem({required this.flower, required this.quantity});

  final Flower flower;
  final int quantity;

  double get totalPrice => flower.price * quantity;

  CartItem copyWith({Flower? flower, int? quantity}) {
    return CartItem(
      flower: flower ?? this.flower,
      quantity: quantity ?? this.quantity,
    );
  }
}
