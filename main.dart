import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/eco_colors.dart';

void main() {
  runApp(const EcoSnapApp());
}

class EcoSnapApp extends StatelessWidget {
  const EcoSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EcoSnap',
      theme: ThemeData(
        scaffoldBackgroundColor: EcoColors.cream,
        colorScheme: ColorScheme.fromSeed(seedColor: EcoColors.green),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}