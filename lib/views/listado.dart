import 'package:flutter/material.dart';
import '../controllers/items_controller.dart';
import '../models/item.dart';
import 'detalle.dart';
import 'widgets/item_list_tile.dart';

class Listado extends StatelessWidget {
  const Listado({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Item> items = ItemsController.getItems();

    return Scaffold(
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ItemListTile(
            item: item,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Detalle(item: item)),
              );
            },
          );
        },
      ),
    );
  }
}
