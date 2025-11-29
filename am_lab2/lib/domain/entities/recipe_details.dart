class RecipeDetails {
  final int id;
  final String title;
  final String imageUrl;
  final double rating;
  final String reviews;
  final String cookTime;
  final bool isBookmarked;

  final String chefName;
  final String chefImage;
  final String chefLocation;
  final bool isFollowing;

  final String servingServes;
  final int servingTotalItems;

  final List<Ingredient> ingredients;

  RecipeDetails({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.cookTime,
    required this.isBookmarked,
    required this.chefName,
    required this.chefImage,
    required this.chefLocation,
    required this.isFollowing,
    required this.ingredients,

    required this.servingServes,
    required this.servingTotalItems,
  });
}

class Ingredient {
  final int id;
  final String name;
  final String quantity;
  final String iconUrl;

  Ingredient({
    required this.id,
    required this.name,
    required this.quantity,
    required this.iconUrl,
  });
}