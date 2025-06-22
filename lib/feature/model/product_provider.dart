import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lavanda/feature/model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  String _searchQuery = "";

  List<Product> get allProducts =>
      _filteredProducts.isNotEmpty || _searchQuery.isNotEmpty
          ? _filteredProducts
          : _allProducts;

  // ✅ تهيئة تحميل جديد
  void clearProducts() {
    _allProducts.clear();
    _filteredProducts.clear();
    _searchQuery = "";
    notifyListeners();
  }

  // ✅ تحميل المنتجات من API باستخدام limit و skip (pagination)
  Future<void> fetchProducts({required int limit, required int skip}) async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products?limit=$limit&skip=$skip'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List productsJson = data['products'];

        final List<Product> fetchedProducts = productsJson
            .map((json) => Product.fromJson(json))
            .toList();

        _allProducts.addAll(fetchedProducts);
        notifyListeners();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      rethrow;
    }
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

  // ✅ الفلترة حسب التصنيف
  List<Product> getProductsByCategory(String category) {
    final filtered = _allProducts.where(
      (product) => product.category.toLowerCase() == category.toLowerCase(),
    ).toList();

    print('✅ Found \${filtered.length} products in category "\$category"');
    return filtered;
  }

  // ❌ لم يعد يُستخدم هذا بعد استخدام pagination — موجود للمرجعية فقط
  Future<void> setProducts(List<Product> products) async {
    await Future.delayed(Duration(milliseconds: 500)); // محاكاة تأخير
    _allProducts.clear();
    _allProducts.addAll(products);
    _filteredProducts.clear();
    _searchQuery = "";
    notifyListeners();
  }
}