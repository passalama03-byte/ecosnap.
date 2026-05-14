import 'package:flutter/material.dart';
import '../theme/eco_colors.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: EcoColors.green,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.camera_alt,
                color: Colors.white,
                size: 48,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'EcoSnap',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w900,
                color: EcoColors.green,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Snap • Sort • Save\nthe Planet',
              textAlign: TextAlign.center,
              style: TextStyle(
                height: 1.5,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: EcoColors.text,
              ),
            ),
            const SizedBox(height: 28),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: EcoColors.green,
              ),
            ),
            const Spacer(),
            SizedBox(
              height: 150,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(height: 58, color: EcoColors.green),
                  Positioned(
                    bottom: 38,
                    child: Icon(
                      Icons.landscape,
                      size: 170,
                      color: EcoColors.lightGreen.withOpacity(0.9),
                    ),
                  ),
                  const Positioned(
                    bottom: 26,
                    left: 34,
                    child: Icon(Icons.park, size: 74, color: EcoColors.green),
                  ),
                  const Positioned(
                    bottom: 28,
                    right: 34,
                    child: Icon(Icons.forest, size: 78, color: EcoColors.green),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}