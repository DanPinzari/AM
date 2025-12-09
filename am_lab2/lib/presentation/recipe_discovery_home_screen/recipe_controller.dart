import 'package:get/get.dart';
import 'package:dan_s_application/domain/entities/recipe.dart';
import 'package:dan_s_application/domain/usecases/get_feed_usecase.dart';

class RecipeController extends GetxController {
  final GetFeedUseCase getFeedUseCase;

  RecipeController(this.getFeedUseCase);

  var isLoading = true.obs;
  var recipes = <Recipe>[].obs;
  var newRecipes = <Recipe>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFeed();
  }

  Future<void> loadFeed() async { //homescreen
    try {
      isLoading.value = true;

      final feed = await getFeedUseCase(); //apeleaza

      recipes.value = feed.recipes;
      newRecipes.value = feed.newRecipes;

    } catch (e) {
      print("Error loading feed: $e");
    } finally {
      isLoading.value = false;
    }
  }
}