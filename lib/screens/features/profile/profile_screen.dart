import 'package:flutter/material.dart';
import '../../shared/app_layout.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppLayout(
      title: "Profile",
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 50),
            SizedBox(height: 16),
            Text("Admin User", style: TextStyle(fontSize: 22)),
            SizedBox(height: 8),
            Text("admin@email.com"),
          ],
        ),
      ),
    );
  }
}
