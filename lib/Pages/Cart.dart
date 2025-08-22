import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart_cubit/Models/CartModel.dart';
import 'package:shopping_cart_cubit/State/CartState.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: BlocBuilder<CartModel, CartState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: state.cart.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart, color: Colors.grey, size: 80),
                        Text(
                          'No Items in Cart',
                          style: TextStyle(color: Colors.grey, fontSize: 20),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: state.cart.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        key: ValueKey(state.cart[index].name),
                        title: Text(state.cart[index].name),
                        subtitle: Text(
                          "\$" + state.cart[index].price.toString(),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove),
                          tooltip: 'Remove',
                          onPressed: () => context.read<CartModel>().removeFromCart(
                            state.cart[index],
                          ),
                        ),
                      );
                    },
                  ),
          );
        },
      ),
      bottomNavigationBar: Center(
        heightFactor: 2,
        child: context.watch<CartModel>().state.cart.isEmpty
                ? SizedBox(height: 0)
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Total Price: \$${(context.watch<CartModel>().state.cart.fold<double>(0, (previousValue, element) => previousValue + element.price)).toStringAsFixed(2)}", 
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        child: const Text('Checkout', style: TextStyle(fontSize: 15)),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Thanks for shopping!\nCheckout successful!',
                              ),
                            ),
                          );
                          context.read<CartModel>().clearCart();
                        },
                      ),
                    ],
                  )
          
      ),
    );
  }
}