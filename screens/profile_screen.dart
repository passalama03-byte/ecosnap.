import 'package:flutter/material.dart';
import '../theme/eco_colors.dart';
import '../widgets/eco_page.dart';
import '../widgets/list_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      ('Edit Profile', Icons.edit),
      ('My Impact', Icons.eco),
      ('Settings', Icons.settings),
      ('Help & Support', Icons.help_outline),
      ('About Us', Icons.info_outline),
    ];

    return EcoPage(
      child: Column(
        children: [
          const SizedBox(height: 12),
          const CircleAvatar(
            radius: 52,
            backgroundColor: EcoColors.paleGreen,
            child: Icon(Icons.person, color: EcoColors.green, size: 62),
          ),
          const SizedBox(height: 12),
          const Text(
            'pasang',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900),
          ),
          const Text(
            'pasang@email.com',
            style: TextStyle(color: EcoColors.muted),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: EcoColors.green,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Eco Points', style: TextStyle(color: Colors.white70)),
                SizedBox(height: 6),
                Text(
                  '1,250',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final option in options)
            ListCard(
              icon: option.$2,
              title: option.$1,
              subtitle: '',
              trailing: const Icon(Icons.chevron_right),
            ),
          const SizedBox(height: 8),
          const ListCard(
            icon: Icons.logout,
            title: 'Log Out',
            subtitle: '',
            iconColor: Colors.red,
          ),
        ],
      ),
    );
  }
}