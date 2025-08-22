import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart_cubit/Models/ProductModel.dart';
import 'package:shopping_cart_cubit/State/WishlistState.dart';

class WishlistModel extends Cubit<WishlistState>{
  WishlistModel() : super(WishlistState(wishlist: []));


  void addToWishlist(Product product){
    emit(WishlistState(wishlist: [...state.wishlist, product]));
  }

  void removeFromWishlist(Product product){
    emit(WishlistState(wishlist: state.wishlist..remove(product)));
  }

  void clearWishlist(){
    emit(WishlistState(wishlist: []));
  }
}