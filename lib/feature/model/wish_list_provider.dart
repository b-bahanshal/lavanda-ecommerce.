import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'product_model.dart';

class WishlistProvider with ChangeNotifier {
  final List<Product> _wishlistItems = [];

  List<Product> get wishlistItems => _wishlistItems;

  WishlistProvider() {
    _loadWishlistFromPrefs();
  }

  void addToWishlist(Product product) async {
    if (!_wishlistItems.any((item) => item.id == product.id)) {
      _wishlistItems.add(product);
      product.isFavorite = true;
      notifyListeners();
      await _saveWishlistToPrefs();
    }
  }

  void removeFromWishlist(String productId) async {
    _wishlistItems.removeWhere((item) {
      if (item.id.toString() == productId) {
        item.isFavorite = false;
        return true;
      }
      return false;
    });
    notifyListeners();
    await _saveWishlistToPrefs();
  }

  bool isInWishlist(String productId) {
    return _wishlistItems.any((item) => item.id.toString() == productId);
  }

  Future<void> _saveWishlistToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> wishlistJsonList = _wishlistItems
        .map((product) => json.encode(product.toJson()))
        .toList();
    await prefs.setStringList('wishlist', wishlistJsonList);
  }

  Future<void> _loadWishlistFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? wishlistJsonList = prefs.getStringList('wishlist');

    if (wishlistJsonList != null) {
      _wishlistItems.clear();
      _wishlistItems.addAll(wishlistJsonList.map((jsonStr) {
        final jsonMap = json.decode(jsonStr);
        final product = Product.fromJson(jsonMap);
        product.isFavorite = true;
        return product;
      }));
      notifyListeners();
    }
  }
}
