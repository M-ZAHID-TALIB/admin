import 'package:flutter/material.dart';
import '../../shared/app_layout.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: "Settings",
      child: ListView(
        children: const [
          SwitchListTile(
            value: true,
            onChanged: null,
            title: Text("Dark Mode"),
          ),
          SwitchListTile(
            value: false,
            onChanged: null,
            title: Text("Notifications"),
          ),
        ],
      ),
    );
  }
}
