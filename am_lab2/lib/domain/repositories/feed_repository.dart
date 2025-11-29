import '../entities/feed.dart';
import '../entities/recipe_details.dart';

abstract class FeedRepository {
  Future<Feed> getFeed();
  Future<RecipeDetails> getRecipeDetails(int id);
}