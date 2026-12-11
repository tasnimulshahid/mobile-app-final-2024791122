import 'package:shared_preferences/shared_preferences.dart';
class FavoritesStorage {
  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorites') ?? [];
  }
  Future<void> toggleFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList('favorites') ?? [];
    if (ids.contains(id)) { ids.remove(id); } else { ids.add(id); }
    if (!await prefs.setStringList('favorites', ids)) {
      throw Exception('Could not save favorite');
    }
  }
}
