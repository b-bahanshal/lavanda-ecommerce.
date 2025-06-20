// import 'package:flutter/material.dart';
// import 'package:lavanda/feature/model/product_model.dart';
// class CartProvider with ChangeNotifier {
//   int _quantity = 1;
//   List<Product> _cartItems = [];
//   List<Product> get cartItems => _cartItems;
//   int get quantity => _quantity;
//   void increaseQuantity() {
//     _quantity++;
//     notifyListeners();
//   }
//   void decreaseQuantity() {
//     if (_quantity > 0) {
//       _quantity--;
//       notifyListeners();
//     }
//   }
//   void addToCart(Product product) {
//     _cartItems.add(product);
//     notifyListeners();
//   }
//   void removeFromCart(Product product) {
//     _cartItems.remove(product);
//     notifyListeners();
//   }
//   bool isInCart(Product product) {
//     return _cartItems.any((item) => item.id == product.id);
//   }
//   double get totalPrice {
//     return _cartItems.fold(
//       0,
//       (double sum, item) => sum + (item.price * _quantity),
//     );
//   }
//   void clearCart() {
//     _cartItems.clear();
//     notifyListeners();
//   }
// }

import 'package:flutter/material.dart';
import 'package:lavanda/feature/model/product_model.dart';

/// A single item in the cart with product and quantity.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

/// Cart Provider with full cart logic.
class CartProvider with ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  /// Add product to cart, or increase quantity if already exists.
  void addToCart(Product product) {
    final index = _cartItems.indexWhere(
      (item) => item.product.id.toString() == product.id.toString(),
    );
    if (index >= 0) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartItem(product: product, quantity: 1));
    }
    notifyListeners();
  }

  /// Remove a product completely from the cart.
  void removeFromCart(Product product) {
    _cartItems.removeWhere(
      (item) => item.product.id.toString() == product.id.toString(),
    );
    notifyListeners();
  }

  void increaseQuantity(String productId) {
    final index = _cartItems.indexWhere(
      (item) => item.product.id.toString() == productId.toString(),
    );
    if (index != -1) {
      _cartItems[index].quantity++; // يمكن زيادة الكمية حتى لو كانت صفراً
      notifyListeners();
    }
  }

  // void decreaseQuantity(String productId) {
  //   final index = _cartItems.indexWhere(
  //     (item) => item.product.id.toString() == productId.toString(),
  //   );

  //   if (index != -1) {
  //     if (_cartItems[index].quantity > 1) {
  //       _cartItems[index].quantity--;
  //     } else {
  //       // إزالة المنتج تماماً عندما تصل الكمية إلى 1
  //       _cartItems.removeAt(index);
  //     }
  //     notifyListeners();
  //   }
  // }

  /// تُعيد true إذا تم حذف المنتج من السلة
  bool decreaseQuantity(String productId) {
    final index = _cartItems.indexWhere(
      (item) => item.product.id.toString() == productId.toString(),
    );

    if (index != -1) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
        notifyListeners();
        return false; // لم يتم الحذف
      } else {
        _cartItems.removeAt(index);
        notifyListeners();
        return true; // ✅ تم الحذف
      }
    }

    return false;
  }

  /// Total cart price.
  double get totalPrice {
    return _cartItems.fold(
      0.0,
      (sum, item) =>
          sum + (item.product.price.toDouble() * item.quantity.toDouble()),
    );
  }

  /// Clear all cart items.
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  /// Get quantity for a specific product.
  int getProductQuantity(String productId) {
    final index = _cartItems.indexWhere(
      (item) => item.product.id.toString() == productId.toString(),
    );
    return index >= 0 ? _cartItems[index].quantity : 0;
  }
}
