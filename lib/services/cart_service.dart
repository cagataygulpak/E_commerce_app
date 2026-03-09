import 'package:e_commerce_app/model/product_model.dart';
import 'package:flutter/material.dart';

class CartItem {
  final Products product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
}

class CartService {
  static final ValueNotifier<List<CartItem>> cartNotifier = ValueNotifier([]);
  static void addToCart(Products product) {
    final cart = cartNotifier.value;
    final index = cart.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      cart[index].quantity++;
    } else {
      cart.add(CartItem(product: product));
    }

    cartNotifier.value = List.from(cart);
  }

  static void removeFromCart(Products product, {bool removeAll = false}) {
    final cart = cartNotifier.value;
    final index = cart.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      if (removeAll || cart[index].quantity == 1) {
        cart.removeAt(index);
      } else {
        cart[index].quantity--;
      }
      cartNotifier.value = List.from(cart);
    }
  }

  static double get totalPrice {
    return cartNotifier.value.fold(0, (total, item) => total + ((item.product.price ?? 0) * item.quantity));
  }
}
