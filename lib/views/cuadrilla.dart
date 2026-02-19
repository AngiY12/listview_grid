import 'package:flutter/material.dart';
import '../controllers/items_controller.dart';
import '../models/item.dart';
import 'widgets/item_grid_tile.dart';
import 'detalle.dart';

class Cuadrilla extends StatelessWidget {
  const Cuadrilla({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Item> items = ItemsController.getItems();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 columnas
            childAspectRatio: 3 / 4, // relación ancho/alto
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return ItemGridTile(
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
      ),
    );
  }
}
