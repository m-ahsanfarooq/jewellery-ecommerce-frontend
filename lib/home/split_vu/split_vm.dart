import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class SplitVM extends BaseViewModel {
  int selectedIndex = 0;

  void onIndexChanged(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}

///model [CHISplit] for `UKSplitView`.
class CHISplit {
  final String title;
  final IconData icon;
  final Widget page;

  CHISplit(this.title, this.icon, this.page);
}
