import 'package:admin/screens/dashboard/dashboard_screen.dart';
import 'package:admin/screens/features/documents/documents_screen.dart';
import 'package:admin/screens/features/notification/notification_screen.dart';
import 'package:admin/screens/features/profile/profile_screen.dart';
import 'package:admin/screens/features/settings/settings_screen.dart';
import 'package:admin/screens/features/store/store_screen.dart';
import 'package:admin/screens/features/task/task_screen.dart';
import 'package:admin/screens/features/transaction/transaction_screen.dart';
import 'package:admin/screens/main/controllers/AppMenuController.dart';
import 'package:admin/responsive.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'components/side_menu.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  Widget _getSelectedScreen(MenuItem menu) {
    switch (menu) {
      case MenuItem.transaction:
        return const TransactionScreen();
      case MenuItem.task:
        return const TaskScreen();
      case MenuItem.documents:
        return const DocumentsScreen();
      case MenuItem.store:
        return const StoreScreen();
      case MenuItem.notification:
        return const NotificationScreen();
      case MenuItem.profile:
        return const ProfileScreen();
      case MenuItem.settings:
        return const SettingsScreen();
      case MenuItem.dashboard:
      default:
        return const DashboardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final menuController = context.watch<AppMenuController>();
    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      key: menuController.scaffoldKey,

      // ✅ Drawer only for mobile
      drawer: Responsive.isDesktop(context)
          ? null
          : const Drawer(child: SideMenu()),

      body: SafeArea(
        child: Row(
          children: [
            // ✅ Sidebar only for desktop
            if (Responsive.isDesktop(context))
              const SizedBox(
                width: 250,
                child: SideMenu(),
              ),

            Expanded(
              child: _getSelectedScreen(menuController.selectedMenu),
            ),
          ],
        ),
      ),
    );
  }
}
