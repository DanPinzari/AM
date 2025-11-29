import 'package:dan_s_application/domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required int id,
    required String name,
    required double rating,
    required String time,
    required bool isBookmarked,
    required String imageUrl,
  }) : super(
    id: id,
    name: name,
    rating: rating,
    time: time,
    isBookmarked: isBookmarked,
    imageUrl: imageUrl,
  );

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      time: json['time'] ?? '',
      isBookmarked: json['is_bookmarked'] ?? false,
      imageUrl: json['image'] ?? '',
    );
  }
}