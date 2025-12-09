import 'package:dan_s_application/domain/entities/feed.dart';
import 'package:dan_s_application/domain/repositories/feed_repository.dart';
import 'package:dan_s_application/domain/entities/recipe_details.dart';
import '../datasources/feed_remote_data_source.dart';

class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource dataSource;

  FeedRepositoryImpl(this.dataSource);

  @override
  Future<Feed> getFeed() async {
    return await dataSource.getFeed();
  }

  @override
  Future<RecipeDetails> getRecipeDetails(int id) async {
    return await dataSource.getRecipeDetails(id); //
  }
}