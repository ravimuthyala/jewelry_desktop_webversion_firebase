import 'package:flutter/foundation.dart';

class WishlistStore extends ChangeNotifier {
  final Set<String> _ids = {};

  Set<String> get ids => _ids;

  bool isWished(String id) => _ids.contains(id);

  void toggle(String id) {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    notifyListeners();
  }

  void remove(String id) {
    _ids.remove(id);
    notifyListeners();
  }

  void clear() {
    _ids.clear();
    notifyListeners();
  }
}
