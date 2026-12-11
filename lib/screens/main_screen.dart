import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'favorites_screen.dart';
import 'about_screen.dart';
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  void changePage(int index) => setState(() => selectedIndex = index);
  @override
  Widget build(BuildContext context) {
    final pages = [HomeScreen(onSearch: () => changePage(1)), const SearchScreen(), const FavoritesScreen()];
    return Scaffold(appBar: AppBar(title: Text(['RecipeExplora','Search','Favorites'][selectedIndex], style: const TextStyle(fontWeight: FontWeight.bold)), actions: [IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen())), icon: const Icon(Icons.account_circle_outlined))]), body: pages[selectedIndex], bottomNavigationBar: NavigationBar(selectedIndex: selectedIndex, onDestinationSelected: changePage, destinations: const [NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'), NavigationDestination(icon: Icon(Icons.search), label: 'Search'), NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favorites')]));
  }
}
