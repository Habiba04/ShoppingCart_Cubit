import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart_cubit/Models/CartModel.dart';
import 'package:shopping_cart_cubit/Models/WishlistModel.dart';
import 'package:shopping_cart_cubit/Pages/Catalog.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartModel>(create: (context) => CartModel()),
        BlocProvider<WishlistModel>(create: (context) => WishlistModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: Catalog(),
      ),
    );
  }
}
