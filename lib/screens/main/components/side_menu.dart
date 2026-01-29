import 'package:admin/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../controllers/AppMenuController.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final menuController = context.watch<AppMenuController>();

    return Container(
      color: secondaryColor,
      child: ListView(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage("assets/images/admin.png"),
          ),
          const SizedBox(height: 20),
          const Divider(),
          _DrawerTile(
            title: "Dashboard",
            svgSrc: "assets/icons/menu_dashbord.svg",
            menu: MenuItem.dashboard,
            isSelected: menuController.selectedMenu == MenuItem.dashboard,
          ),
          _DrawerTile(
            title: "Transaction",
            svgSrc: "assets/icons/menu_tran.svg",
            menu: MenuItem.transaction,
            isSelected: menuController.selectedMenu == MenuItem.transaction,
          ),
          _DrawerTile(
            title: "Task",
            svgSrc: "assets/icons/menu_task.svg",
            menu: MenuItem.task,
            isSelected: menuController.selectedMenu == MenuItem.task,
          ),
          _DrawerTile(
            title: "Documents",
            svgSrc: "assets/icons/menu_doc.svg",
            menu: MenuItem.documents,
            isSelected: menuController.selectedMenu == MenuItem.documents,
          ),
          _DrawerTile(
            title: "Store",
            svgSrc: "assets/icons/menu_store.svg",
            menu: MenuItem.store,
            isSelected: menuController.selectedMenu == MenuItem.store,
          ),
          _DrawerTile(
            title: "Notification",
            svgSrc: "assets/icons/menu_notification.svg",
            menu: MenuItem.notification,
            isSelected: menuController.selectedMenu == MenuItem.notification,
          ),
          _DrawerTile(
            title: "Profile",
            svgSrc: "assets/icons/menu_profile.svg",
            menu: MenuItem.profile,
            isSelected: menuController.selectedMenu == MenuItem.profile,
          ),
          _DrawerTile(
            title: "Settings",
            svgSrc: "assets/icons/menu_setting.svg",
            menu: MenuItem.settings,
            isSelected: menuController.selectedMenu == MenuItem.settings,
          ),
        ],
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final String title;
  final String svgSrc;
  final MenuItem menu;
  final bool isSelected;

  const _DrawerTile({
    required this.title,
    required this.svgSrc,
    required this.menu,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        context.read<AppMenuController>().setMenu(menu);
        if (Navigator.canPop(context)) Navigator.pop(context);
      },
      leading: SvgPicture.asset(
        svgSrc,
        height: 16,
        // ignore: deprecated_member_use
        color: isSelected ? primaryColor : Colors.white54,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? primaryColor : Colors.white54,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
