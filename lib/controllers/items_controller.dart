import '../models/item.dart';

class ItemsController {
  // Lista estática de ejemplo
  static List<Item> getItems() {
    return [
      Item(
        id: 1,
        name: 'Manzana',
        description: 'Manzana roja, dulce y crujiente.',
        imagePath: 'assets/frutas/apple.png',
        price: 1.20,
      ),
      Item(
        id: 2,
        name: 'Banana',
        description: 'Banana madura, rica en potasio.',
        imagePath: 'assets/frutas/banana.png',
        price: 0.80,
      ),
      Item(
        id: 3,
        name: 'Naranja',
        description: 'Naranja jugosa, fuente de vitamina C.',
        imagePath: 'assets/frutas/orange.png',
        price: 1.00,
      ),
      Item(
        id: 4,
        name: 'Kiwi',
        description: 'Kiwi ácido y refrescante.',
        imagePath: 'assets/frutas/kiwi.png',
        price: 1.50,
      ),
      Item(
        id: 5,
        name: 'Uvas',
        description: 'Racimo de uvas dulces.',
        imagePath: 'assets/frutas/grapes.png',
        price: 2.30,
      ),
      Item(
        id: 6,
        name: 'Fresa',
        description: 'Fresas frescas y aromáticas.',
        imagePath: 'assets/frutas/strawberry.png',
        price: 2.00,
      ),
    ];
  }
}
