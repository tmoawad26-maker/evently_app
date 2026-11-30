import 'package:flutter/widgets.dart';

class LayoutProvider extends ChangeNotifier {
  int currentIndex = 0;
  void selectedIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }
}
