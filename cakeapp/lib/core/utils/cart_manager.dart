import 'package:cakeapp/Core/utils/AdditemtoCart.dart';

class CartManager {
  static final List<AdditemtoCart> _cartItems = [];

  static List<AdditemtoCart> get cartItems => _cartItems;

  static void addItem(AdditemtoCart item) {
    _cartItems.add(item);
  }

  static void removeItem(AdditemtoCart item) {
    _cartItems.remove(item);
  }

  static void clearCart() {
    _cartItems.clear();
  }

  // favourite

  static final List<AdditemtoCart> _favouriteItems = [];

  static List<AdditemtoCart> get favouriteItems => _favouriteItems;

  static void addFavourtieItem(AdditemtoCart item) {
    _favouriteItems.add(item);
  }

  static void removeFavourtieItem(AdditemtoCart item) {
    _favouriteItems.remove(item);
  }

  static void clearFavourtieCart() {
    _favouriteItems.clear();
  }
}
