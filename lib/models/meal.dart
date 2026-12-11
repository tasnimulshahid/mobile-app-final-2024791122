class Meal {
  final String id, name, image, category, area, instructions, youtube;
  final List<String> ingredients;
  const Meal({required this.id, required this.name, required this.image,
    required this.category, required this.area, required this.instructions,
    required this.ingredients, this.youtube = ''});
  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final name = (json['strIngredient$i'] ?? '').toString().trim();
      final measure = (json['strMeasure$i'] ?? '').toString().trim();
      if (name.isNotEmpty) ingredients.add('$measure $name'.trim());
    }
    return Meal(id: json['idMeal'] ?? '', name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '', category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '', instructions: json['strInstructions'] ?? '',
      youtube: json['strYoutube'] ?? '', ingredients: ingredients);
  }
}
