import 'package:flutter/foundation.dart';
import '../models/product_detail.dart';

class CartLine {
  final ProductDetail product;
  int qty;
  final String? finish;
  final String? size; // or ring size

  CartLine({
    required this.product,
    this.qty = 1,
    this.finish,
    this.size,
  });
}

class CartStore extends ChangeNotifier {
  final List<CartLine> _items = [];
  List<CartLine> get items => List.unmodifiable(_items);

  int get totalItems => _items.fold(0, (sum, e) => sum + e.qty);

  int get subtotal => _items.fold(0, (sum, e) => sum + (e.product.price * e.qty));

  void add(ProductDetail p, {int qty = 1, String? finish, String? size}) {
    // Merge same product + same variant into one line
    final idx = _items.indexWhere((e) =>
        e.product.id == p.id &&
        e.finish == finish &&
        e.size == size);

    if (idx >= 0) {
      _items[idx].qty += qty;
    } else {
      _items.add(CartLine(product: p, qty: qty, finish: finish, size: size));
    }
    notifyListeners();
  }

  void removeLineAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void removeProduct(String productId) {
    _items.removeWhere((e) => e.product.id == productId);
    notifyListeners();
  }

  void setQty(int index, int qty) {
    if (qty < 1) qty = 1;
    _items[index].qty = qty;
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
