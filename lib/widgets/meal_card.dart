import 'package:flutter/material.dart';
import '../models/meal.dart';
import 'food_image.dart';
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;
  const MealCard({super.key, required this.meal, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(color: Colors.white, elevation: 0, margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), child: ListTile(onTap: onTap, leading: ClipRRect(borderRadius: BorderRadius.circular(12), child: FoodImage(url: meal.image, width: 64, height: 64)), title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text(meal.area), trailing: const Icon(Icons.chevron_right)));
}
