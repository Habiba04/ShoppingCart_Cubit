import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart_cubit/Models/ProductModel.dart';
import 'package:shopping_cart_cubit/State/CartState.dart';

class CartModel extends Cubit<CartState>{
  CartModel() : super(CartState(cart: []));


  void addToCart(Product product){
    emit(CartState(cart: [...state.cart, product]));
  }

  void removeFromCart(Product product){
    emit(CartState(cart: state.cart..remove(product)));
  }

  void clearCart(){
    emit(CartState(cart: []));
  }
}