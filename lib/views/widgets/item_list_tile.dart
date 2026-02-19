import 'package:flutter/material.dart';
import '../../models/item.dart';

class ItemListTile extends StatelessWidget {
  final Item item;
  final VoidCallback onTap;

  const ItemListTile({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(item.imagePath, width: 56, height: 56, fit: BoxFit.cover),
      title: Text(item.name),
      subtitle: Text(item.description, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Text('\$${item.price.toStringAsFixed(2)}'),
      onTap: onTap,
    );
  }
}
