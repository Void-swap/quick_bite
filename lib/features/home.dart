import 'package:flutter/material.dart';
import '../../../services/local.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final db = LocalDB();
  List items = [];

  bool protein = false;
  bool lowCal = false;
  bool vegan = false;

  @override
  void initState() {
    items = db.getItems();
    super.initState();
  }

  List filtered() {
    return items.where((i) {
      if (protein && i['protein'] < 20) return false;
      if (lowCal && i['calories'] > 500) return false;
      if (vegan && !i['vegan']) return false;
      return true;
    }).toList();
  }

  Widget chip(String text, bool val, Function onTap) {
    return GestureDetector(
      onTap: () => setState(() => onTap()),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: val ? Colors.black : Colors.white,
        child: Text(
          text,
          style: TextStyle(color: val ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = filtered();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "FUEL YOUR AMBITION.",
              style: Theme.of(context).textTheme.headlineLarge,
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                chip("HIGH PROTEIN", protein, () => protein = !protein),
                const SizedBox(width: 10),
                chip("LOW CAL", lowCal, () => lowCal = !lowCal),
                const SizedBox(width: 10),
                chip("VEGAN", vegan, () => vegan = !vegan),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final item = list[i];

                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/item', arguments: item);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(16),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(item['image'], height: 150),
                          Text(item['name']),
                          Text("₹${item['price']}"),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
