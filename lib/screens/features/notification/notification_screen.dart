import 'package:flutter/material.dart';
import '../../shared/app_layout.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: "Notifications",
      child: ListView.separated(
        itemCount: 6,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF2A2D3E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              "Notification message ${index + 1}",
              style: const TextStyle(fontSize: 16),
            ),
          );
        },
      ),
    );
  }
}
