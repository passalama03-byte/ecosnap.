import 'package:flutter/material.dart';
import '../theme/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import '../widgets/eco_page.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EcoPage(
      appBar: const EcoAppBar(title: 'Rewards'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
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
                      Text('Your Balance', style: TextStyle(color: Colors.white70)),
                      SizedBox(height: 4),
                      Text(
                        '1,250',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text('Eco Points', style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 34,
                  backgroundColor: Color(0xffd9f0c8),
                  child: Icon(
                    Icons.emoji_events,
                    color: EcoColors.yellow,
                    size: 36,
                  ),
                ),
              ],
            ),
          ),
          const SectionHeader(title: 'Achievements', action: 'View All'),
          const Row(
            children: [
              Achievement(icon: Icons.camera_alt, label: 'First Scan'),
              Achievement(icon: Icons.eco, label: 'Eco Starter'),
              Achievement(icon: Icons.public, label: 'Green Hero'),
            ],
          ),
          const SectionHeader(title: 'Challenges', action: 'View All'),
          const ProgressCard(title: 'Scan 10 Items', value: 0.7, points: '+50 pts'),
          const ProgressCard(title: 'Recycle 5 Items', value: 0.55, points: '+75 pts'),
          const ProgressCard(title: 'Save 1kg of CO₂', value: 0.8, points: '+100 pts'),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.action,
  });

  final String title;
  final String action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 22, 0, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
          ),
          Text(
            action,
            style: const TextStyle(
              color: EcoColors.green,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class Achievement extends StatelessWidget {
  const Achievement({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: EcoColors.paleGreen,
            child: Icon(icon, color: EcoColors.green, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class ProgressCard extends StatelessWidget {
  const ProgressCard({
    super.key,
    required this.title,
    required this.value,
    required this.points,
  });

  final String title;
  final double value;
  final String points;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.recycling, color: EcoColors.green),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                  color: EcoColors.green,
                  backgroundColor: EcoColors.paleGreen,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            points,
            style: const TextStyle(
              color: EcoColors.green,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
