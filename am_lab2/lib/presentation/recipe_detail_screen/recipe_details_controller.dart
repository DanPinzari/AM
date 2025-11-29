import 'package:get/get.dart';
import 'package:dan_s_application/domain/entities/recipe_details.dart';
import 'package:dan_s_application/domain/usecases/get_recipe_details_usecase.dart';

class RecipeDetailsController extends GetxController {
  final GetRecipeDetailsUseCase useCase;

  RecipeDetailsController(this.useCase);

  var isLoading = true.obs;
  RecipeDetails? details;

  Future<void> loadDetails(int id) async {
    try {
      isLoading.value = true;
      details = await useCase(id);
    } catch (e) {
      print("Error loading details: $e");
    } finally {
      isLoading.value = false;
    }
  }
}