import 'package:dan_s_application/domain/entities/recipe_details.dart';

class RecipeDetailsModel extends RecipeDetails {
  RecipeDetailsModel({
    required super.id,
    required super.title,
    required super.imageUrl,
    required super.rating,
    required super.reviews,
    required super.cookTime,
    required super.isBookmarked,
    required super.chefName,
    required super.chefImage,
    required super.chefLocation,
    required super.isFollowing,
    required super.ingredients,
    required super.servingServes,
    required super.servingTotalItems,
  });

  factory RecipeDetailsModel.fromJson(Map<String, dynamic> json) {
    final serving = json['serving'];
    final recipe = json['recipe'];
    final chef = json['chef'];
    final ingredientsJson = json['ingredients'] as List;

    return RecipeDetailsModel(
      id: recipe['id'],
      title: recipe['title'],
      imageUrl: recipe['image'],
      rating: (recipe['rating'] as num).toDouble(),
      reviews: recipe['reviews'],
      cookTime: recipe['cook_time'],
      isBookmarked: recipe['is_bookmarked'],

      chefName: chef['name'],
      chefImage: chef['profile_image'],
      chefLocation: chef['location'],
      isFollowing: chef['is_following'],

      ingredients: ingredientsJson.map((item) {
        return Ingredient(
          id: item['id'],
          name: item['name'],
          quantity: item['quantity'],
          iconUrl: item['icon'],
        );
      }).toList(),

      // 🔥 Aici adaugi noile câmpuri
      servingServes: serving['serves'],
      servingTotalItems: serving['total_items'],
    );
  }
}