import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'recipe_model.dart';

class RecipeController extends GetxController {
  var isLoading = true.obs; //variabile reactive
  var recipes = [].obs;
  var newRecipes = [].obs;

  @override
  void onInit() {
    loadRecipes();
    super.onInit();
  }

  Future<void> loadRecipes() async { //*******
    try {
      final String response =
      await rootBundle.loadString('assets/data/recipes.json');
      final data = json.decode(response);


      recipes.value = (data['recipes'] as List)
          .map((item) => Recipe.fromJson(item))
          .toList();


      newRecipes.value = data['new_recipes'];

    } catch (e) {
      print("Error loading JSON: $e");
    } finally {
      isLoading.value = false;
    }
  }
}