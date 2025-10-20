import 'package:flutter/foundation.dart';

class GridViewModel extends ChangeNotifier {
  final List<String> items = List.generate(20, (i) => 'Item ${i + 1}');
  int selectedIndex = -1;

  void addItem() {
    items.add('Item ${items.length + 1}');
    notifyListeners();
  }

  void select(int index) {
    if (index < 0 || index >= items.length) return;
    selectedIndex = index;
    notifyListeners();
  }

  void clear() {
    items.clear();
    selectedIndex = -1;
    notifyListeners();
  }
}