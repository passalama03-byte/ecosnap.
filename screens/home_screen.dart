import 'package:flutter/material.dart';
import '../theme/eco_colors.dart';
import '../widgets/eco_page.dart';
import 'nearby_centres_screen.dart';
import 'scan_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EcoPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, pasang!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Let's make a positive\nimpact today.",
                      style: TextStyle(color: EcoColors.muted),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: EcoColors.green,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Eco Points', style: TextStyle(color: Colors.white70)),
                      SizedBox(height: 4),
                      Text(
                        '1,250',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text('Top 10%', style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Color(0xffd9f0c8),
                  child: Icon(
                    Icons.emoji_events,
                    color: EcoColors.yellow,
                    size: 34,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Center(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ScanScreen()),
                );
              },
              child: Container(
                width: 148,
                height: 148,
                decoration: const BoxDecoration(
                  color: EcoColors.paleGreen,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 94,
                    height: 94,
                    decoration: const BoxDecoration(
                      color: EcoColors.green,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 42,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Center(
            child: Column(
              children: [
                Text(
                  'Scan Now',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                SizedBox(height: 4),
                Text(
                  'Start scanning your waste',
                  style: TextStyle(color: EcoColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Quick Actions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              QuickAction(icon: Icons.history, label: 'History', onTap: () {}),
              QuickAction(icon: Icons.menu_book, label: 'Guide', onTap: () {}),
              QuickAction(icon: Icons.star, label: 'Rewards', onTap: () {}),
              QuickAction(
                icon: Icons.place,
                label: 'Nearby',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NearbyCentresScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class QuickAction extends StatelessWidget {
  const QuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Icon(icon, color: EcoColors.green),
              const SizedBox(height: 7),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}