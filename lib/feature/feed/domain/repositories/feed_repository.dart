import '../../../../core/api/data_state.dart';
import '../entities/post.dart';

abstract class FeedRepository {
  Future<DataState<List<Post>>> getFeed();
}