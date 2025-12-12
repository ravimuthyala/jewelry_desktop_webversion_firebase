import 'package:flutter/foundation.dart';
import '../models/address.dart';

class AddressStore extends ChangeNotifier {
  final List<Address> _addresses = [];
  List<Address> get addresses => List.unmodifiable(_addresses);

  Address? get defaultAddress {
    if (_addresses.isEmpty) return null;
    return _addresses.firstWhere(
      (a) => a.isDefault,
      orElse: () => _addresses.first,
    );
  }

  void upsert(Address a) {
    final idx = _addresses.indexWhere((x) => x.id == a.id);
    if (a.isDefault) {
      for (final x in _addresses) {
        x.isDefault = false;
      }
    }
    if (idx >= 0) {
      _addresses[idx] = a;
    } else {
      _addresses.add(a);
    }
    notifyListeners();
  }

  void setDefault(String id) {
    for (final a in _addresses) {
      a.isDefault = a.id == id;
    }
    notifyListeners();
  }

  void remove(String id) {
    _addresses.removeWhere((a) => a.id == id);
    notifyListeners();
  }
}
