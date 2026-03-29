import 'package:flutter/material.dart';
import '../models/book.dart';

class CartProvider with ChangeNotifier {
  final List<Book> _items = [];

  List<Book> get items => _items;

  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    for (var item in _items) {
      total += item.price - (item.price * (item.discount / 100));
    }
    return total;
  }

  void addItem(Book book) {
    _items.add(book);
    notifyListeners();
  }

  void removeItem(Book book) {
    _items.remove(book);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
