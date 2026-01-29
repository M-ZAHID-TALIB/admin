import 'package:flutter/material.dart';
import '../../shared/app_layout.dart';
import '../../shared/info_card.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: "Tasks",
      child: GridView.count(
        crossAxisCount: MediaQuery.of(context).size.width < 900 ? 2 : 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: const [
          InfoCard(title: "Total Tasks", subtitle: "42"),
          InfoCard(title: "Completed", subtitle: "30"),
          InfoCard(title: "Pending", subtitle: "12"),
        ],
      ),
    );
  }
}
