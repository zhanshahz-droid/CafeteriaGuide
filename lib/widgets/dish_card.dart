import 'package:flutter/material.dart';
import '../models/dish.dart';

class DishCard extends StatelessWidget {
  final Dish dish;
  final VoidCallback onTap;

  const DishCard({Key? key, required this.dish, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ListTile(
        title: Text(dish.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${dish.stall} - ${dish.category}'),
        trailing: Text('RM ${dish.price.toStringAsFixed(2)}', 
          style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16)),
        onTap: onTap,
      ),
    );
  }
}
