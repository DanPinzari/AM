// lib/domain/entities/recipe.dart
class Recipe {
  final int id;
  final String name;
  final double rating;
  final String time;
  final bool isBookmarked;
  final String imageUrl;

  const Recipe({
    required this.id,
    required this.name,
    required this.rating,
    required this.time,
    required this.isBookmarked,
    required this.imageUrl,
  });
}