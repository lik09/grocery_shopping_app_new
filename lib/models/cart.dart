
import 'package:grocery_shopping_app_new/models/product.dart';

class CartItem {
  Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class Cart {
  static List<CartItem> items = [];

  // Add product
  static void add(Product product) {
    // Check if product already exists
    final index = items.indexWhere((item) => item.product.name == product.name);
    if (index != -1) {
      items[index].quantity++; // increase quantity
    } else {
      items.add(CartItem(product: product));
    }
  }

  // Subtract or remove
  static void subtract(Product product) {
    final index = items.indexWhere((item) => item.product.name == product.name);
    if (index != -1) {
      if (items[index].quantity > 1) {
        items[index].quantity--; // decrease quantity
      } else {
        items.removeAt(index); // remove item if quantity = 1
      }
    }
  }

  static void clear() {
    items.clear();
  }
}