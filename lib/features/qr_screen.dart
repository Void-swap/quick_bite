import 'dart:async';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QRScreen extends StatefulWidget {
  const QRScreen({super.key});

  @override
  State<QRScreen> createState() => _QRScreenState();
}

class _QRScreenState extends State<QRScreen> {
  int seconds = 600;

  @override
  void initState() {
    Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds == 0) t.cancel();
      setState(() => seconds--);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("SCAN TO UNLOCK"),

            const SizedBox(height: 20),

            QrImageView(
              data: data['item'],
              size: 200,
            ),

            const SizedBox(height: 20),

            Text("Expires in $seconds sec"),
          ],
        ),
      ),
    );
  }
}