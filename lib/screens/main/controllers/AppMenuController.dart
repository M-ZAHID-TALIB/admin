import 'package:flutter/material.dart';

enum MenuItem {
  dashboard,
  transaction,
  task,
  documents,
  store,
  notification,
  profile,
  settings,
}

class AppMenuController extends ChangeNotifier {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  MenuItem _selectedMenu = MenuItem.dashboard;

  MenuItem get selectedMenu => _selectedMenu;

  void setMenu(MenuItem menu) {
    if (_selectedMenu == menu) return;
    _selectedMenu = menu;
    notifyListeners();
  }

  void openDrawer() {
    scaffoldKey.currentState?.openDrawer();
  }
}
