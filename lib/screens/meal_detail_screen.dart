import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import '../widgets/food_image.dart';
import '../widgets/error_view.dart';
class MealDetailScreen extends StatefulWidget {
  final String mealId;
  const MealDetailScreen({super.key, required this.mealId});
  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}
class _MealDetailScreenState extends State<MealDetailScreen> {
  final api = MealApi();
  final storage = FavoritesStorage();
  Meal? meal;
  bool loading = true, error = false, favorite = false, saving = false;
  @override
  void initState() { super.initState(); load(); }
  Future<void> load() async {
    setState(() { loading = true; error = false; });
    try { final item = await api.fetchMealDetails(widget.mealId); final ids = await storage.getFavorites(); if (mounted) setState(() { meal = item; favorite = ids.contains(item.id); }); }
    catch (_) { if (mounted) setState(() => error = true); }
    finally { if (mounted) setState(() => loading = false); }
  }
  Future<void> toggle() async {
    setState(() => saving = true);
    try { await storage.toggleFavorite(widget.mealId); if (mounted) setState(() => favorite = !favorite); }
    catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Unable to save favorite'))); }
    finally { if (mounted) setState(() => saving = false); }
  }
  Future<void> video() async {
    try { if (await launchUrl(Uri.parse(meal!.youtube), mode: LaunchMode.externalApplication)) return; } catch (_) {}
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Unable to open video')));
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Recipe Details'), actions: [IconButton(onPressed: loading || error || saving ? null : toggle, icon: Icon(favorite ? Icons.favorite : Icons.favorite_border, color: favorite ? Colors.red : null))]), body: loading ? const Center(child: CircularProgressIndicator()) : error ? ErrorView(onRetry: load) : ListView(padding: const EdgeInsets.all(20), children: [ClipRRect(borderRadius: BorderRadius.circular(20), child: FoodImage(url: meal!.image, width: double.infinity, height: 240)), const SizedBox(height: 20), Text(meal!.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)), Wrap(spacing: 8, children: [Chip(label: Text(meal!.category)), Chip(label: Text(meal!.area))]), const SizedBox(height: 12), const Text('Ingredients', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), for (final ingredient in meal!.ingredients) Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Row(children: [const Icon(Icons.check_circle_outline, size: 19), const SizedBox(width: 10), Expanded(child: Text(ingredient))])), const SizedBox(height: 20), const Text('Instructions', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 8), Text(meal!.instructions, style: const TextStyle(height: 1.6)), const SizedBox(height: 16), const Text('Use halal-certified meat and verify all ingredient labels.'), if (meal!.youtube.isNotEmpty) FilledButton(onPressed: video, child: const Text('Watch video'))]));
}
