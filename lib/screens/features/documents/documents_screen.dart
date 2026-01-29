import 'package:flutter/material.dart';
import '../../shared/app_layout.dart';
import '../../shared/info_card.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: "Documents",
      child: GridView.count(
        crossAxisCount: MediaQuery.of(context).size.width < 900 ? 2 : 4,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: const [
          InfoCard(title: "PDF Files", subtitle: "132"),
          InfoCard(title: "Word Files", subtitle: "89"),
          InfoCard(title: "Excel Files", subtitle: "64"),
          InfoCard(title: "Other Files", subtitle: "45"),
        ],
      ),
    );
  }
}
