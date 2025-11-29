import 'recipe.dart';

class Feed {
  final List<Recipe> recipes;
  final List<Recipe> newRecipes;

  const Feed({
    required this.recipes,
    required this.newRecipes,
  });
}