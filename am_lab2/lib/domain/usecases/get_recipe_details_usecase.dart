import 'package:dan_s_application/domain/entities/recipe_details.dart';
import 'package:dan_s_application/domain/repositories/feed_repository.dart';

class GetRecipeDetailsUseCase {
  final FeedRepository repository;

  GetRecipeDetailsUseCase(this.repository);

  Future<RecipeDetails> call(int id) {
    return repository.getRecipeDetails(id);
  }
}