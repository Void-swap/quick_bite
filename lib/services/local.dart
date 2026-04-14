import 'package:get_storage/get_storage.dart';

class LocalDB {
  final box = GetStorage();

  // ITEMS (static seed)
  List getItems() {
    return [
      {
        "id": "1",
        "name": "Power Bar",
        "price": 120,
        "calories": 220,
        "protein": 20,
        "vegan": false,
        "image": "https://i.imgur.com/8Km9tLL.png",
      },
      {
        "id": "2",
        "name": "Keto Crunch",
        "price": 150,
        "calories": 450,
        "protein": 25,
        "vegan": true,
        "image": "https://i.imgur.com/5tj6S7Ol.png",
      },
    ];
  }

  void saveReservation(Map data) {
    box.write('reservation', data);
  }

  Map? getReservation() {
    return box.read('reservation');
  }

  void saveHealth(Map data) {
    box.write('health', data);
  }

  Map getHealth() {
    return box.read('health') ?? {"calories": 1200, "protein": 45};
  }
}
