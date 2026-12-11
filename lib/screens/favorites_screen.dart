import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import '../widgets/error_view.dart';
import 'meal_detail_screen.dart';
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}
class _FavoritesScreenState extends State<FavoritesScreen> {
  final api = MealApi();
  final storage = FavoritesStorage();
  List<Meal> meals = [];
  bool loading = true, error = false;
  @override
  void initState() { super.initState(); load(); }
  Future<void> load() async {
    setState(() { loading = true; error = false; });
    try { final ids = await storage.getFavorites(); final items = <Meal>[]; for (final id in ids) { items.add(await api.fetchMealDetails(id)); } if (mounted) setState(() => meals = items); }
    catch (_) { if (mounted) setState(() => error = true); }
    finally { if (mounted) setState(() => loading = false); }
  }
  @override
  Widget build(BuildContext context) => loading ? const Center(child: CircularProgressIndicator()) : error ? ErrorView(onRetry: load) : meals.isEmpty ? const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.favorite_border, size: 48), Text('No favorites yet')])) : RefreshIndicator(onRefresh: load, child: ListView.builder(itemCount: meals.length, itemBuilder: (_,i) => MealCard(meal: meals[i], onTap: () async { await Navigator.push(context, MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: meals[i].id))); if (mounted) load(); })));
}
