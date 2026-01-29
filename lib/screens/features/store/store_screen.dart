import 'package:flutter/material.dart';
import '../../shared/app_layout.dart';
import '../../shared/info_card.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: "Store",
      child: GridView.count(
        crossAxisCount: MediaQuery.of(context).size.width < 900 ? 2 : 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: const [
          InfoCard(title: "Products", subtitle: "320"),
          InfoCard(title: "Out of Stock", subtitle: "18"),
          InfoCard(title: "Categories", subtitle: "12"),
        ],
      ),
    );
  }
}
