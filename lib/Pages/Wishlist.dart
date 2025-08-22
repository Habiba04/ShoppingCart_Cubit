import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart_cubit/Models/CartModel.dart';
import 'package:shopping_cart_cubit/Models/WishlistModel.dart';
import 'package:shopping_cart_cubit/Pages/Cart.dart';
import 'package:shopping_cart_cubit/State/CartState.dart';
import 'package:shopping_cart_cubit/State/WishlistState.dart';

class Wishlist extends StatelessWidget {
  const Wishlist({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart_rounded),
                tooltip: 'Cart',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Cart()),
                  );
                },
          )
        ],),
      body: BlocBuilder<WishlistModel, WishlistState>(
        builder: (context, wishlistState) {
          return BlocBuilder<CartModel, CartState>(
            builder: (context, cartState) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: wishlistState.wishlist.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.favorite_border,
                              color: Colors.grey,
                              size: 80,
                            ),
                            SizedBox(height: 5),
                            Text(
                              'No Items in Wishlist',
                              style: TextStyle(color: Colors.grey, fontSize: 20),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(height: 10),
                        itemCount: wishlistState.wishlist.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(color: Colors.grey.shade300),
                            ),
                            key: ValueKey(wishlistState.wishlist[index]),
                            title: Text(wishlistState.wishlist[index].name),
                            subtitle: Text(
                              "\$" + wishlistState.wishlist[index].price.toString(),
                            ),
                            leading: Icon(
                              Icons.favorite,
                              color: Colors.red,
                              size: 30,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: 'Remove',
                                  onPressed: () => context.read<WishlistModel>().removeFromWishlist(
                                    wishlistState.wishlist[index],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Add to Cart',
                                  icon:
                                      cartState.cart.contains(
                                        wishlistState.wishlist[index],
                                      )
                                      ? const Icon(Icons.check, color: Colors.green)
                                      : const Icon(Icons.add),
                                  onPressed: () {
                                    if (!cartState.cart.contains(
                                      wishlistState.wishlist[index],
                                    )) {
                                      context.read<CartModel>().addToCart(
                                        wishlistState.wishlist[index],
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              );
            }
          );
        },
      ),
    );
  }
}