import 'package:flutter/material.dart';
import '../widgets/eco_app_bar.dart';
import '../widgets/eco_page.dart';
import '../widgets/list_card.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key, this.showBack = false});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final rows = [
      ('Plastic', 'Bottles, containers and packaging go in recycling bin.', Icons.water_drop),
      ('Paper', 'Newspapers, boxes and paper should be clean and dry.', Icons.description),
      ('Glass', 'Glass bottles and jars are 100% recyclable.', Icons.wine_bar),
      ('Metal', 'Aluminium cans, tins and metal items are recyclable.', Icons.local_drink),
      ('General Waste', 'Items that cannot be recycled go to landfill.', Icons.delete_outline),
    ];

    return EcoPage(
      appBar: EcoAppBar(title: 'Recycling Guide', showBack: showBack),
      child: Column(
        children: [
          for (final row in rows)
            ListCard(
              icon: row.$3,
              title: row.$1,
              subtitle: row.$2,
              trailing: const Icon(Icons.chevron_right),
            ),
        ],
      ),
    );
  }
}