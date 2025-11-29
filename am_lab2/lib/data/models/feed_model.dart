import 'package:dan_s_application/domain/entities/feed.dart';
import 'package:dan_s_application/domain/entities/recipe.dart';
import 'recipe_model.dart';

class FeedModel extends Feed {
  FeedModel({
    required List<Recipe> recipes,
    required List<Recipe> newRecipes,
  }) : super(
    recipes: recipes,
    newRecipes: newRecipes,
  );

  factory FeedModel.fromJson(Map<String, dynamic> json) {
    return FeedModel(
      recipes: (json['recipes'] as List)
          .map((item) => RecipeModel.fromJson(item))
          .toList(),
      newRecipes: (json['new_recipes'] as List)
          .map((item) => RecipeModel.fromJson(item))
          .toList(),
    );
  }
}