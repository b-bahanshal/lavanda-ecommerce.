import 'package:flutter/material.dart';
import 'package:lavanda/feature/model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  // bool _isLoading = false;

  // Getter للتحميل
  // bool get isLoading => _isLoading;

  // Getter يعرض المنتجات حسب البحث، أو الكل إذا لا يوجد فلترة
  List<Product> get allProducts =>
      _filteredProducts.isNotEmpty || _searchQuery.isNotEmpty
          ? _filteredProducts
          : _allProducts;

  String _searchQuery = "";

  // دالة لتحديث المنتجات من API
  Future<void> setProducts(List<Product> products) async {
    // _isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(milliseconds: 500)); // محاكاة تأخير
    _allProducts.clear();
    _allProducts.addAll(products);
    _filteredProducts.clear();
    _searchQuery = "";
    // _isLoading = false;
    notifyListeners();
  }

  // ✅ البحث حسب اسم المنتج
  void searchProductsByName(String query) {
    _searchQuery = query.trim().toLowerCase();

    if (_searchQuery.isEmpty) {
      _filteredProducts.clear();
    } else {
      _filteredProducts = _allProducts
          .where((product) =>
              product.title.toLowerCase().contains(_searchQuery))
          .toList();
    }

    notifyListeners();
  }

  List<Product> getProductsByCategory(String category) {
    final filtered = _allProducts.where(
      (product) => product.category.toLowerCase() == category.toLowerCase(),
    ).toList();

    print('✅ Found ${filtered.length} products in category "$category"');
    return filtered;
  }
}
