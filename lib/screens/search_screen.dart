import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import '../widgets/error_view.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  final api = MealApi();

  List<Meal> meals = [];

  String searchedWord = '';

  bool loading = false;
  bool error = false;
  bool searched = false;

  Future<void> search() async {
    if (controller.text.trim().isEmpty || loading) return;

    FocusScope.of(context).unfocus();

    setState(() {
      searchedWord = controller.text.trim();
      loading = true;
      error = false;
      searched = true;
    });

    try {
      final items = await api.searchMeals(searchedWord);

      if (mounted) {
        setState(() {
          meals = items;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          error = true;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: controller,
            enabled: !loading,
            onSubmitted: (_) => search(),
            decoration: InputDecoration(
              hintText: 'Search recipes',
              filled: true,
              fillColor: const Color(0xFFE8EFE6),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              suffixIcon: IconButton(
                onPressed: search,
                icon: const Icon(Icons.search),
              ),
            ),
          ),
        ),
        Expanded(
          child: loading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : error
                  ? ErrorView(onRetry: search)
                  : meals.isEmpty
                      ? Center(
                          child: searched
                              ? Wrap(
                                  alignment: WrapAlignment.center,
                                  spacing: 5,
                                  children: [
                                    const Text(
                                      'No meal matches',
                                      style: TextStyle(fontSize: 18),
                                    ),
                                    Text(
                                      searchedWord,
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                )
                              : const Text(
                                  'Find your favorite recipe',
                                ),
                        )
                      : ListView.builder(
                          itemCount: meals.length,
                          itemBuilder: (_, i) => MealCard(
                            meal: meals[i],
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MealDetailScreen(
                                  mealId: meals[i].id,
                                ),
                              ),
                            ),
                          ),
                        ),
        ),
      ],
    );
  }
}
