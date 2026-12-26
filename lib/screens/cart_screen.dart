
import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class CartScreen extends StatelessWidget {
  final CartService cartService;

  const CartScreen({
    super.key,
    required this.cartService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: const Color.fromARGB(255, 147, 14, 5),
        foregroundColor: Colors.white,
      ),
      body: ListenableBuilder(
        listenable: cartService,
        builder: (context, child) {
          if (cartService.cartItems.isEmpty) {
            return const Center(
              child: Text(
                'Your cart is empty!',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: cartService.cartItems.length,
            itemBuilder: (context, index) {
              final product = cartService.cartItems[index];

              return ListTile(
                leading: const Icon(Icons.shopping_bag),
                title: Text(product.name),
                subtitle: Text('Rs. ${product.price}'),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    cartService.removeFromCart(product);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
