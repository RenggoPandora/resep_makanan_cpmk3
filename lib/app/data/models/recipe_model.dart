class Recipe {
  final String id;
  final String name;
  final String description;
  final String imagePath;
  final String category;
  final String duration;
  final String difficulty;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.category,
    required this.duration,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
  });
}
