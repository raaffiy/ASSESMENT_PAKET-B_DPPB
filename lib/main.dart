import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(const EcoCityApp());
}

/// Root widget aplikasi EcoCity – Aplikasi Pelaporan Kebersihan Lingkungan.
class EcoCityApp extends StatelessWidget {
  const EcoCityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EcoCity',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B7A37),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
