import 'package:flutter/material.dart';
import 'package:fronted_end/models/order.dart';

import 'package:fronted_end/services/order_services.dart';

class OrderProvider extends ChangeNotifier {
  List<Order> _orders = [];
  bool _isFetching = false;
  bool get isFetching => _isFetching;
  List<Order> get orders => _orders;
  bool get hasOrder => _orders.isNotEmpty;
  List<Order> get pendingOrder => _orders.where((order) {
        return order.status.toUpperCase() == "PENDING";
      }).toList();

  List<Order> get orderedHistory => _orders.where((order) {
        return order.status.toUpperCase() == 'DONE';
      }).toList();

  void refreshOrder(int id) {
    _orders.removeWhere((order) {
      return order.id == id;
    });
    notifyListeners();
  }

  Future<void> fetchOrders() async {
    // Simulate fetching orders from an API or database
    _isFetching = true;
    notifyListeners();
     try {
    _orders = await OrderServices.getOrders();
  } catch (e) {
    print(e.toString());
  } finally {
    _isFetching = false;
    notifyListeners();
  }
  }
}
