import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/dish.dart';

// Milestone 2 Core: Data survives restart using a dedicated Storage Service
class DishStorage {
  static const _key = 'dishes';

  Future<List<Dish>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key); // the sticky note, or null
    if (raw == null) return [];
    
    return (jsonDecode(raw) as List)
        .map((j) => Dish.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Dish> dishes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key, 
      jsonEncode(dishes.map((d) => d.toJson()).toList())
    );
  }
}
