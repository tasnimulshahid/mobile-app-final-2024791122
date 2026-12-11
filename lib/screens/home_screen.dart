import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/meal_api.dart';
import '../widgets/food_image.dart';
import 'meal_list_screen.dart';
class HomeScreen extends StatefulWidget {
  final VoidCallback onSearch;
  const HomeScreen({super.key, required this.onSearch});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final api = MealApi();
  List<Category> categories = [];
  bool loading = true, error = false;
  @override
  void initState() { super.initState(); load(); }
  Future<void> load() async {
    setState(() { loading = true; error = false; });
    try { final items = await api.fetchCategories(); if (!mounted) return; setState(() => categories = items); }
    catch (_) { if (mounted) setState(() => error = true); }
    finally { if (mounted) setState(() => loading = false); }
  }
  @override
  Widget build(BuildContext context) => RefreshIndicator(onRefresh: load, child: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('A taste of home.', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1B4332))),
    const Text('Bangladeshi flavors and world cuisines.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 20),
    InkWell(onTap: widget.onSearch, borderRadius: BorderRadius.circular(16), child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFE8EFE6), borderRadius: BorderRadius.circular(16)), child: const Row(children: [Icon(Icons.search), SizedBox(width: 12), Text('Find a recipe...')]))),
    const SizedBox(height: 16), const Text('Explore Categories', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 12),
    if (loading) const Center(child: CircularProgressIndicator()) else if (error) OutlinedButton(onPressed: load, child: const Text('Retry categories')) else GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: categories.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisExtent: 120, crossAxisSpacing: 8), itemBuilder: (_,i) { final c = categories[i]; return InkWell(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MealListScreen(category: c.name))), child: Column(children: [ClipRRect(borderRadius: BorderRadius.circular(14), child: FoodImage(url: c.image, width: 94, height: 88)), const SizedBox(height: 6), Text(c.name, maxLines: 1, overflow: TextOverflow.ellipsis)])); }),
    const SizedBox(height: 8), const Text('Use halal-certified meat and verify ingredient labels.', style: TextStyle(fontSize: 12, color: Colors.black54))
  ]));
}
