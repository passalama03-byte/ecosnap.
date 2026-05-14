
import 'package:flutter/material.dart';
import '../theme/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import '../widgets/eco_page.dart';
import '../widgets/list_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Plastic Bottle', 'Recyclable', 'Today, 10:30 AM', '+10', Icons.water_drop),
      ('Coffee Cup', 'General Waste', 'Today, 9:15 AM', '+0', Icons.coffee),
      ('Aluminium Can', 'Recyclable', 'Yesterday, 6:40 PM', '+10', Icons.local_drink),
      ('Cardboard Box', 'Recyclable', 'Yesterday, 2:20 PM', '+10', Icons.inventory_2),
      ('Glass Bottle', 'Recyclable', '12 May 2026, 8:40 AM', '+10', Icons.wine_bar),
    ];

    return EcoPage(
      appBar: const EcoAppBar(title: 'Scan History'),
      child: Column(
        children: [
          for (final item in items)
            ListCard(
              icon: item.$5,
              title: item.$1,
              subtitle: '${item.$2}\n${item.$3}',
              trailing: Text(
                item.$4,
                style: const TextStyle(
                  color: EcoColors.green,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: EcoColors.paleGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Impact',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    StatItem(value: '58', label: 'Items Scanned', icon: Icons.qr_code_scanner),
                    StatItem(value: '41', label: 'Items Recycled', icon: Icons.recycling),
                    StatItem(value: '3.2 kg', label: 'CO₂ Saved', icon: Icons.eco),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatItem extends StatelessWidget {
  const StatItem({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: EcoColors.green),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
        ),
        SizedBox(
          width: 80,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: EcoColors.muted, fontSize: 11),
          ),
        ),
      ],
    );
  }
}
