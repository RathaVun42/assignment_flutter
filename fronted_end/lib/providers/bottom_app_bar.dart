import 'package:flutter/material.dart';

class BottomAppBarState extends ChangeNotifier {
  int _tapIndex = 0;
  int get tapIndex => _tapIndex;

  void setTapIndex(int index) {
    _tapIndex = index;
    notifyListeners();
  }
}
