import 'package:flutter/material.dart';
import '../theme/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import '../widgets/eco_page.dart';
import '../widgets/list_card.dart';

class NearbyCentresScreen extends StatelessWidget {
  const NearbyCentresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final centres = [
      ('Green Earth Recycling', '123 Green St, City', '0.4 km'),
      ('EcoRecycle Centre', '45 Park Ave, City', '1.2 km'),
      ('Clean Planet Hub', '78 Eco Way, City', '2.1 km'),
    ];

    return EcoPage(
      appBar: const EcoAppBar(title: 'Nearby Centres', showBack: true),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search location',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 270,
            decoration: BoxDecoration(
              color: const Color(0xffeef1e7),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                Positioned.fill(child: CustomPaint(painter: MapPainter())),
                const Positioned(
                  top: 52,
                  left: 66,
                  child: Icon(Icons.location_on, color: EcoColors.green, size: 36),
                ),
                const Positioned(
                  top: 136,
                  right: 74,
                  child: Icon(Icons.location_on, color: EcoColors.green, size: 34),
                ),
                const Positioned(
                  bottom: 52,
                  left: 94,
                  child: Icon(Icons.location_on, color: EcoColors.green, size: 34),
                ),
                const Center(
                  child: Icon(Icons.my_location, color: Colors.blue, size: 24),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final centre in centres)
            ListCard(
              icon: Icons.recycling,
              title: centre.$1,
              subtitle: centre.$2,
              trailing: Text(
                centre.$3,
                style: const TextStyle(color: EcoColors.muted),
              ),
            ),
        ],
      ),
    );
  }
}

class MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    final water = Paint()
      ..color = const Color(0xffb7dff4)
      ..strokeWidth = 16
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(20, size.height * 0.2),
      Offset(size.width - 20, size.height * 0.05),
      road,
    );
    canvas.drawLine(
      Offset(10, size.height * 0.62),
      Offset(size.width - 10, size.height * 0.35),
      road,
    );
    canvas.drawLine(
      Offset(size.width * 0.25, 10),
      Offset(size.width * 0.4, size.height - 10),
      road,
    );
    canvas.drawLine(
      Offset(size.width * 0.72, 0),
      Offset(size.width * 0.56, size.height),
      water,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    throw UnimplementedError();
  }
}