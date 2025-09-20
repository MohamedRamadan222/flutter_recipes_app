// ignore_for_file: file_names

class FoodModel {
  final int id;
  final String title;
  final String image;
  final List<String> ingredients;
  final int time;
  final double rating;

  FoodModel({
    required this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.ingredients,
    required this.time,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      id: json['id'] ?? 0,
      title: json['name'] ?? "",
      image: json['image'] ?? "",
      rating: (json['rating'] ?? 0).toDouble(),
      ingredients: List<String>.from(json['ingredients'] ?? []),
      time: ((json['prepTimeMinutes'] ?? 0) + (json['cookTimeMinutes'] ?? 0)),
    );
  }
}
