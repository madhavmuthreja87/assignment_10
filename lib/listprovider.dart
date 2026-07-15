import 'package:flutter/material.dart';

class Listprovider extends ChangeNotifier {
  final List<String> _items = [];
  List<String> get items => _items;

  void additems(String v) {
    if (v.isNotEmpty) {
      _items.add(v);
    }
    notifyListeners();
  }

  void removeitems(int i) {
    _items.removeAt(i);
    notifyListeners();
  }
}
