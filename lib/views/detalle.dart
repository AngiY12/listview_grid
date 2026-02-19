import 'package:flutter/material.dart';
import '../models/item.dart';

class Detalle extends StatelessWidget {
  final Item item;
  const Detalle({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(item.imagePath, width: double.infinity, height: 300, fit: BoxFit.cover),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(item.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(item.description),
            ),
            Text('\$${item.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
