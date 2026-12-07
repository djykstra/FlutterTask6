import 'package:flutter/material.dart';
import 'pages/home.dart';

void main() {
  runApp(const PosKasirApp());
}

class PosKasirApp extends StatelessWidget {
  const PosKasirApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryIndigo = Color(0xFF4338CA);

    return MaterialApp(
      title: 'POS Kasir',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryIndigo,
          primary: primaryIndigo,
        ),
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      ),
      home: const HomePage(
        ownerName: 'Taufik',
        email: 'djykstra@gmail.com',
      ),
    );
  }
}
