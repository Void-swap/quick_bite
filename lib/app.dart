import 'package:flutter/material.dart';
import 'package:quick_bite/features/health_screen.dart';
import 'package:quick_bite/features/home.dart';
import 'package:quick_bite/features/item_detail.dart';
import 'package:quick_bite/features/qr_screen.dart';
import 'package:quick_bite/onboard.dart';
import 'package:quick_bite/theme.dart';

class QuickBiteApp extends StatelessWidget {
  const QuickBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const OnboardingScreen(),
        '/home': (_) => const HomeScreen(),
        '/item': (_) => const ItemDetailScreen(),
        '/qr': (_) => const QRScreen(),
        '/health': (_) => const HealthScreen(),
      },
    );
  }
}
