import '../entities/feed.dart';
import '../repositories/feed_repository.dart';

class GetFeedUseCase {
  final FeedRepository repository;

  GetFeedUseCase(this.repository);

  Future<Feed> call() {
    return repository.getFeed();
  }
}