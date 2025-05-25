import 'package:flutter/material.dart';
import 'product_model.dart';

class WishlistProvider with ChangeNotifier {
  final List<Product> _wishlistItems = [];

  List<Product> get wishlistItems => _wishlistItems;

  void addToWishlist(Product product) {
    if (!_wishlistItems.any((item) => item.id == product.id)) {
      _wishlistItems.add(product);
      product.isFavorite = true;
      notifyListeners();
    }
  }

  void removeFromWishlist(String productId) {
    _wishlistItems.removeWhere((item) {
      if (item.id.toString() == productId) {
        item.isFavorite = false;
        return true;
      }
      return false;
    });
    notifyListeners();
  }

  bool isInWishlist(String productId) {
    return _wishlistItems.any((item) => item.id.toString() == productId);
  }
}
