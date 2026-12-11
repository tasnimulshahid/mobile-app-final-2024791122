import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';
import '../models/category.dart';
import '../data/bangladeshi_recipes.dart';
class MealApi {
  static const baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  final blocked = RegExp(r'\b(pork|bacon|ham|lard|wine|beer|rum|alcohol|whisky|whiskey|vodka|brandy|sherry|sake|mirin|gelatin|gelatine|sausage|salami|pepperoni|chorizo|prosciutto|pancetta|guanciale|mortadella|blood|cider|liqueur|bourbon|cognac|vermouth|marsala|schnapps|tequila|gin|sambuca|port|shortening|rennet)\b', caseSensitive: false);
  bool isAllowed(Meal meal) => meal.category.toLowerCase() != 'pork' &&
      meal.ingredients.isNotEmpty && !blocked.hasMatch('${meal.name} ${meal.ingredients.join(' ')} ${meal.instructions}');
  Future<Map<String, dynamic>> getData(String endpoint, [Map<String,String>? params]) async {
    final url = Uri.parse('$baseUrl/$endpoint').replace(queryParameters: params);
    final response = await http.get(url).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) throw Exception('Unable to load recipes');
    return jsonDecode(response.body) as Map<String,dynamic>;
  }
  List<Meal> parseMeals(Map<String,dynamic> data) =>
      (data['meals'] as List? ?? []).map((j) => Meal.fromJson(j)).toList();
  Future<List<Category>> fetchCategories() async {
    final data = await getData('categories.php');
    return [const Category('Bangladeshi', 'assets/images/kacchi.jpg'), ...(data['categories'] as List? ?? []).map((j) => Category.fromJson(j)).where((c) => c.name != 'Pork')];
  }
  Future<Meal> fetchMealDetails(String id) async {
    for (final meal in BangladeshiRecipes.meals) { if (meal.id == id) return meal; }
    final meals = parseMeals(await getData('lookup.php', {'i':id}));
    if (meals.isEmpty || !isAllowed(meals.first)) throw Exception('Recipe unavailable');
    return meals.first;
  }
  Future<List<Meal>> fetchMeals(String category) async {
    if (category == 'Pork') return [];
    if (category == 'Bangladeshi') {
      return BangladeshiRecipes.meals.where(isAllowed).toList();
    }
    final result = BangladeshiRecipes.meals
        .where((m) => m.category == category && isAllowed(m)).take(5).toList();
    if (result.length == 5) return result;
    final summaries = parseMeals(await getData('filter.php', {'c': category}));
    for (final summary in summaries) {
      final meals = parseMeals(await getData('lookup.php', {'i': summary.id}));
      if (meals.isNotEmpty && isAllowed(meals.first)) {
        result.add(meals.first);
      }
      if (result.length == 5) break;
    }
    return result;
  }
  Future<List<Meal>> searchMeals(String name) async {
    final local = BangladeshiRecipes.meals.where((m) => m.name.toLowerCase().contains(name.toLowerCase())).toList();
    if (local.length >= 5) return local.where(isAllowed).take(5).toList();
    final remote = parseMeals(await getData('search.php', {'s':name}));
    return [...local.where(isAllowed), ...remote.where(isAllowed)].take(5).toList();
  }
}
