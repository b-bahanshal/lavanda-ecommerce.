import 'package:flutter/material.dart';
import 'package:store/feature/model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _allProducts = []; // جميع المنتجات

  List<Product> get allProducts => _allProducts;

  void setProducts(List<Product> products) {
    _allProducts.clear();
    _allProducts.addAll(products);
    notifyListeners();
  }

  List<Product> getProductsByCategory(String category) {
    return _allProducts.where((product) => product.category == category).toList();
  }
}
