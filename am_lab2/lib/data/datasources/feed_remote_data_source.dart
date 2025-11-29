import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/feed_model.dart';
import '../models/recipe_details_model.dart';  

abstract class FeedRemoteDataSource {
  Future<FeedModel> getFeed();
  Future<RecipeDetailsModel> getRecipeDetails(int id);
}

class FeedRemoteDataSourceImpl implements FeedRemoteDataSource {
  final http.Client client;

  FeedRemoteDataSourceImpl(this.client);

  @override
  Future<FeedModel> getFeed() async {
    final response = await client.get(
      Uri.parse('https://test-api-jlbn.onrender.com/v2/feed'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return FeedModel.fromJson(data);
    } else {
      throw Exception('Failed to load feed');
    }
  }

  @override
  Future<RecipeDetailsModel> getRecipeDetails(int id) async {
    final response = await client.get(
      Uri.parse('https://test-api-jlbn.onrender.com/v2/feed/details'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return RecipeDetailsModel.fromJson(data);
    } else {
      throw Exception('Failed to load recipe details');
    }
  }
}