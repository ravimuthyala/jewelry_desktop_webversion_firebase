import 'package:flutter/foundation.dart';
import '../models/address.dart';
import 'cart_store.dart'; // for CartLine

class Order {
  final String id;
  final DateTime createdAt;
  final List<CartLine> lines;

  final int itemTotal;
  final int shipping;
  final int tax;
  final int total;

  final String paymentMethod;  // "card", "paypal"
  final String status;         // "Completed", "Processing", etc.
  final Address shippingAddress;

  Order({
    required this.id,
    required this.createdAt,
    required this.lines,
    required this.itemTotal,
    required this.shipping,
    required this.tax,
    required this.total,
    required this.paymentMethod,
    required this.status,
    required this.shippingAddress,
  });
}

class OrderStore extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  Future<void> addOrder(Order order) async {
    // 🔹 Here you can also write to Firestore / Realtime DB later.
    _orders.insert(0, order); // newest first
    notifyListeners();
  }

  void clear() {
    _orders.clear();
    notifyListeners();
  }
}
