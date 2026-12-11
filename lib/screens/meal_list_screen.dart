import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import '../widgets/error_view.dart';
import 'meal_detail_screen.dart';
class MealListScreen extends StatefulWidget {
  final String category;
  const MealListScreen({super.key, required this.category});
  @override
  State<MealListScreen> createState() => _MealListScreenState();
}
class _MealListScreenState extends State<MealListScreen> {
  final api = MealApi();
  List<Meal> meals = [];
  bool loading = true, error = false;
  @override
  void initState() { super.initState(); load(); }
  Future<void> load() async {
    setState(() { loading = true; error = false; });
    try { final items = await api.fetchMeals(widget.category); if (mounted) setState(() => meals = items); }
    catch (_) { if (mounted) setState(() => error = true); }
    finally { if (mounted) setState(() => loading = false); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(widget.category)), body: loading ? const Center(child: CircularProgressIndicator()) : error ? ErrorView(onRetry: load) : meals.isEmpty ? const Center(child: Text('No suitable recipes found')) : RefreshIndicator(onRefresh: load, child: ListView.builder(itemCount: meals.length, itemBuilder: (_,i) => MealCard(meal: meals[i], onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: meals[i].id)))))));
}
