class Category {
  final String name, image;
  const Category(this.name, this.image);
  factory Category.fromJson(Map<String, dynamic> json) =>
      Category(json['strCategory'] ?? '', json['strCategoryThumb'] ?? '');
}
