import 'package:flutter/material.dart';
import 'package:quick_bite/services/local.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  String score(int protein, int calories) {
    if (protein > 80 && calories < 2000) return "A";
    if (protein > 60) return "B+";
    if (protein > 40) return "B";
    return "C";
  }

  @override
  Widget build(BuildContext context) {
    final db = LocalDB();
    final data = db.getHealth();

    final s = score(data['protein'], data['calories']);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "WEEKLY PERFORMANCE",
              style: Theme.of(context).textTheme.headlineLarge,
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Weekly Health Score"),
                  const SizedBox(height: 20),
                  Text(
                    s,
                    style: const TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.black,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Summary", style: TextStyle(color: Colors.white)),
                  Text(
                    "${data['calories']} kcal",
                    style: const TextStyle(color: Colors.white),
                  ),
                  Text(
                    "${data['protein']}g protein",
                    style: const TextStyle(color: Colors.white),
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
