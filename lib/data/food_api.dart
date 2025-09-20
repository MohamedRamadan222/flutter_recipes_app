import 'package:dio/dio.dart';
import 'package:food_recipe/models/Food_model.dart';

final dio = Dio();

class FoodApi {
  final baseUrl = "https://dummyjson.com/recipes";

  Future<List<FoodModel>> fetchFood({int limit = 10, int skip = 0}) async {
    final response = await dio.get("$baseUrl?limit=$limit&skip=$skip");
    if (response.statusCode == 200) {
      final dataFood = response.data;
      final List foods = dataFood['recipes'];

      return foods.map((item) => FoodModel.fromJson(item)).toList();
    } else {
      throw Exception("Failed to load");
    }
  }
}
