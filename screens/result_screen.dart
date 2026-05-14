import 'package:flutter/material.dart';
import '../theme/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import '../widgets/eco_button.dart';
import '../widgets/eco_page.dart';
import 'main_shell.dart';
import 'scan_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EcoPage(
      appBar: const EcoAppBar(title: 'Scan Results', showBack: true),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: EcoColors.lightGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 46,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.water_drop,
                    color: Color(0xff8fc9ef),
                    size: 62,
                  ),
                ),
                SizedBox(height: 14),
                Text(
                  'Plastic Bottle',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text('♻ Recyclable', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const InfoCard(
            title: 'What to do?',
            body: 'Rinse the bottle and place it in the recycling bin.',
            icon: Icons.recycling,
          ),
          const InfoCard(
            title: 'Environmental Impact',
            body: 'Recycling this item saves 0.12 kg of CO₂.',
            icon: Icons.park,
          ),
          const InfoCard(
            title: 'You Earned',
            body: '+10 Eco Points',
            icon: Icons.emoji_events,
          ),
          const SizedBox(height: 8),
          EcoButton(
            text: 'Scan Again',
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ScanScreen()),
              );
            },
          ),
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const MainShell()),
                    (_) => false,
              );
            },
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.title,
    required this.body,
    required this.icon,
  });

  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: EcoColors.green),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: const TextStyle(color: EcoColors.muted, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
