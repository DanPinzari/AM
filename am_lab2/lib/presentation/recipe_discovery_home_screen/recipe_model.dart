//structura

class Recipe {
  final int id;
  final String name;
  final double rating;
  final String time;
  final String image;
  final bool? isBookmarked;

  Recipe({
    required this.id,
    required this.name,
    required this.rating,
    required this.time,
    required this.image,
    this.isBookmarked,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      name: json['name'],
      rating: (json['rating'] is int)
          ? (json['rating'] as int).toDouble()
          : json['rating'],
      time: json['time'],
      image: json['image'],
      isBookmarked: json['isBookmarked'] ?? false,
    );
  }
}