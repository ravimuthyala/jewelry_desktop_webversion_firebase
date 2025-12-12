// lib/models/order.dart
import '../state/cart_store.dart';
import '../models/address.dart';

class Order {
  final String id;
  final DateTime createdAt;
  final List<CartLine> lines;
  final int itemTotal;
  final int shipping;
  final int tax;
  final int total;
  final String paymentMethod; // "card" or "paypal"
  final String status;        // "paid", "failed", etc.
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'itemTotal': itemTotal,
      'shipping': shipping,
      'tax': tax,
      'total': total,
      'paymentMethod': paymentMethod,
      'status': status,
      'shippingAddress': {
        'fullName': shippingAddress.fullName,
        'phone': shippingAddress.phone,
        'email': shippingAddress.email,
        'line1': shippingAddress.line1,
        'line2': shippingAddress.line2,
        'city': shippingAddress.city,
        'state': shippingAddress.state,
        'pincode': shippingAddress.pincode,
      },
      'items': lines.map((line) {
        return {
          'productId': line.product.id,
          'title': line.product.title,
          'price': line.product.price,
          'qty': line.qty,
          'finish': line.finish,
          'size': line.size,
        };
      }).toList(),
    };
  }
}
