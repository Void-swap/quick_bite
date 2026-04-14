import 'package:flutter/material.dart';
import '../../../services/local.dart';

class ItemDetailScreen extends StatelessWidget {
  const ItemDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)!.settings.arguments as Map;
    final db = LocalDB();

    return Scaffold(
      body: Column(
        children: [
          Image.network(item['image'], height: 250),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  item['name'],
                  style: Theme.of(context).textTheme.headlineLarge,
                ),

                Text("${item['calories']} kcal"),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    final reservation = {
                      "item": item['name'],
                      "expires": DateTime.now()
                          .add(const Duration(minutes: 10))
                          .toString(),
                    };

                    db.saveReservation(reservation);

                    Navigator.pushNamed(context, '/qr', arguments: reservation);
                  },
                  child: const Text("RESERVE NOW"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
