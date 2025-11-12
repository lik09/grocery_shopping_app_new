import 'package:grocery_shopping_app_new/models/product.dart';

class Favorite {
  static List<Product> items = [];

  static void add(Product product) {
    if (!items.any((item) => item.name == product.name)) {
      items.add(product);
    }
  }

  static void remove(Product product) {
    items.removeWhere((item) => item.name == product.name);
  }

  static bool isFavorite(Product product) {
    return items.any((item) => item.name == product.name);
  }
}
