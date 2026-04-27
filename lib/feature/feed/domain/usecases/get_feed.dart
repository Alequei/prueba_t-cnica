import '../../../../core/api/data_state.dart';
import '../entities/post.dart';
import '../repositories/feed_repository.dart';

class GetFeed {

  GetFeed(this.repository);
  final FeedRepository repository;

  Future<DataState<List<Post>>> call() {
    return repository.getFeed();
  }
}