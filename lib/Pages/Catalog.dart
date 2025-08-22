import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart_cubit/Models/CartModel.dart';
import 'package:shopping_cart_cubit/Models/ProductModel.dart';
import 'package:shopping_cart_cubit/Models/WishlistModel.dart';
import 'package:shopping_cart_cubit/Pages/Cart.dart';
import 'package:shopping_cart_cubit/Pages/Wishlist.dart';
import 'package:shopping_cart_cubit/State/CartState.dart';
import 'package:shopping_cart_cubit/State/WishlistState.dart';

class Catalog extends StatelessWidget {
  Catalog({super.key});

  //catalog
  final List<Product> catalog = [
    Product( 'Apple Juice', 3.99),
    Product('Whole Wheat Bread', 2.49),
    Product( 'Organic Orange Juice',  4.99),
    Product( 'Milk',  4.99),
    Product( 'Eggs',  2.99),
    Product( 'Body Wash',  4.99),
    Product( 'Fresh Ground Coffee',  5.99),
    Product( 'Trash Bags',  1.99),
    Product( 'Lays Potato Chips',  2.79),
    Product( 'Frozen Chicken',  7.99),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            tooltip: 'Wishlist',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Wishlist()),
              );
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                tooltip: 'Cart',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Cart()),
                  );
                },
              ),
              Positioned(
                child: 
                BlocBuilder<CartModel, CartState>(
                  builder: (context, state) {
                    return CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text("${state.cart.length}"),
                    );
                  },
                ),
              )
            ],
          )
        ],
      ),
      body: BlocBuilder<CartModel, CartState>(
        builder: (context, cartState) {
          return BlocBuilder<WishlistModel, WishlistState>(
            builder: (context, wishlistState) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: catalog.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      key: ValueKey(catalog[index]),
                      title: Text(catalog[index].name),
                      subtitle: Text(
                        "\$" + catalog[index].price.toString(),
                      ),
                      leading: Icon(Icons.shopping_bag_outlined),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              if (!wishlistState.wishlist.contains(
                                catalog[index],
                              )) {
                                context.read<WishlistModel>().addToWishlist(
                                  catalog[index],
                                );
                              }
                              else {
                                context.read<WishlistModel>().removeFromWishlist(
                                  catalog[index],
                                );
                              }
                            },
                            tooltip: 'Favorites',
                            icon:
                                wishlistState.wishlist.contains(
                                  catalog[index],
                                )
                                ? const Icon(Icons.favorite, color: Colors.red)
                                : const Icon(Icons.favorite_outline),
                          ),
                          IconButton(
                            tooltip: 'Add to cart',
                            icon:
                                cartState.cart.contains(
                                  catalog[index],
                                )
                                ? const Icon(Icons.check, color: Colors.green)
                                : const Icon(Icons.add_shopping_cart_outlined),
                            onPressed: () {
                              if (!cartState.cart.contains(
                                catalog[index],
                              )) {
                                context.read<CartModel>().addToCart(
                                  catalog[index],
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