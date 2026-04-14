import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "YOUR SMART",
              style: Theme.of(context).textTheme.headlineLarge,
            ),

            const Text(
              "SNACK",
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w900,
                color: Color(0xFF22C55E),
              ),
            ),

            Text("COMPANION", style: Theme.of(context).textTheme.headlineLarge),

            const SizedBox(height: 20),

            const Text("Pre-order healthy snacks and pick them up in seconds."),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
              child: const Text("GET STARTED"),
            ),
          ],
        ),
      ),
    );
  }
}
