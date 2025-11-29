import 'package:flutter/material.dart';
import '../presentation/recipe_discovery_home_screen/recipe_discovery_home_screen.dart';
import '../presentation/recipe_detail_screen/recipe_detail_screen.dart';

import '../presentation/app_navigation_screen/app_navigation_screen.dart';

class AppRoutes {
  static const String recipeDiscoveryHomeScreen =
      '/recipe_discovery_home_screen';
  static const String recipeDetailScreen = '/recipe_detail_screen';

  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
    recipeDiscoveryHomeScreen: (context) => RecipeDiscoveryHomeScreen(),
    recipeDetailScreen: (context) {
      final id = ModalRoute.of(context)!.settings.arguments as int;
      return RecipeDetailScreen(id: id);
    },
    appNavigationScreen: (context) => AppNavigationScreen(),
    initialRoute: (context) => RecipeDiscoveryHomeScreen()
  };
}
