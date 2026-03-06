import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';
import '../models/flower_model.dart';
import '../services/cart_service.dart';
import 'cart_screen.dart';

class PurchaseScreen extends StatefulWidget {
  const PurchaseScreen({super.key, required this.flower});

  final Flower flower;

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState extends State<PurchaseScreen> {
  int quantity = 1;

  double get totalPrice => widget.flower.price * quantity;

  void _increase() {
    setState(() {
      quantity += 1;
    });
  }

  void _decrease() {
    if (quantity <= 1) return;
    setState(() {
      quantity -= 1;
    });
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CartScreen()),
    );
  }

  void _addToCart() {
    CartService.instance.addToCart(widget.flower, quantity);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Da them $quantity x ${widget.flower.name} vao gio hang',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        title: const Text('Chi tiet san pham'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ValueListenableBuilder<List<CartItem>>(
              valueListenable: CartService.instance.cartItems,
              builder: (context, items, _) {
                final count = CartService.instance.totalProducts;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      onPressed: _openCart,
                      icon: const Icon(Icons.shopping_cart_outlined),
                    ),
                    if (count > 0)
                      Positioned(
                        top: 4,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE53935),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          constraints: const BoxConstraints(minWidth: 18),
                          child: Text(
                            '$count',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: AspectRatio(
                aspectRatio: 16 / 11,
                child: Hero(
                  tag: 'flower-image-${widget.flower.id}',
                  child: Image.network(
                    widget.flower.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFECEFF3),
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported_outlined, size: 34),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              widget.flower.name,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Don gia: \$${widget.flower.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF0F9D58),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 22),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 14,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'So luong',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                  _RoundActionButton(icon: Icons.remove, onTap: _decrease),
                  SizedBox(
                    width: 44,
                    child: Center(
                      child: Text(
                        '$quantity',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  _RoundActionButton(icon: Icons.add, onTap: _increase),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEDF3FF),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFD1E0FF)),
              ),
              child: Column(
                children: [
                  _SummaryRow(
                    label: 'Don gia',
                    value: '\$${widget.flower.price.toStringAsFixed(2)}',
                  ),
                  const SizedBox(height: 10),
                  _SummaryRow(
                    label: 'So luong',
                    value: '$quantity',
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(height: 1),
                  ),
                  _SummaryRow(
                    label: 'Tong tien',
                    value: '\$${totalPrice.toStringAsFixed(2)}',
                    isTotal: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Tong tien tam tinh',
                      style: TextStyle(color: Color(0xFF667085)),
                    ),
                    Text(
                      '\$${totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: _addToCart,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
                child: const Text('Them vao gio hang'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundActionButton extends StatelessWidget {
  const _RoundActionButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFE9EEFB),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, size: 20, color: const Color(0xFF27364A)),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, this.isTotal = false});

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontWeight: isTotal ? FontWeight.w800 : FontWeight.w600,
      fontSize: isTotal ? 18 : 15,
      color: isTotal ? const Color(0xFF1D2939) : const Color(0xFF475467),
    );

    return Row(
      children: [
        Text(label, style: textStyle),
        const Spacer(),
        Text(value, style: textStyle),
      ],
    );
  }
}
