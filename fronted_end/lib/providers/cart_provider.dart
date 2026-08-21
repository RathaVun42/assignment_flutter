import 'package:flutter/material.dart';
import 'package:fronted_end/models/cart_item.dart';
import 'package:fronted_end/models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;
  bool _hasNew = false;
  bool get hasNew => _hasNew;
  void setHasNewCart(bool hasNew) {
    _hasNew = hasNew;
    notifyListeners();
  }

  int get itemCount {
    return _items.fold(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  void addQty(CartItem cart) {
    _items.forEach((item) {
      if (cart.product.id == item.product.id) {
        item.quantity++;
      }
      notifyListeners();
    });
  }

  void minusQty(CartItem cart) {
    _items.forEach((item) {
      if (cart.product.id == item.product.id) {
        if (cart.quantity > 1) {
          item.quantity--;
        } else {
          _items.remove(cart);
        }
      }
      notifyListeners();
    });
  }

  void add(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
      _hasNew = true;
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  double get totalPrice => _items.fold(0, (sum, item) {
        return sum += (item.product.price * item.quantity);
      });

  // double get totalPrice =>
  //     _items.fold(0, (sum, item) => sum + item.price);
}
