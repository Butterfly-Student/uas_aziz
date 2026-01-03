class Recipe {
  final String id;
  final String name;
  final String ingredients;
  final String instructions;
  final String category;
  final String image;

  Recipe({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    required this.category,
    required this.image,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id']?.toString() ?? '0',
      name: json['name'] ?? '',
      ingredients: json['ingredients'] ?? '',
      instructions: json['instructions'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? 'https://via.placeholder.com/200',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'ingredients': ingredients,
      'instructions': instructions,
      'category': category,
      'image': image,
    };
  }
}