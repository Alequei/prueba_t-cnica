import 'package:example_solier/feature/feed/infrastructure/datasources/feed_datasource.dart';
import 'package:example_solier/feature/feed/infrastructure/models/post_dto.dart';

import '../../domain/entities/post.dart';
import '../../domain/repositories/feed_repository.dart';

import '../../../../core/api/data_state.dart';

class FeedRepositoryImpl implements FeedRepository {
  FeedRepositoryImpl(this.datasource);
  final FeedDatasource datasource;

  @override
  Future<DataState<List<Post>>> getFeed() async {
    final result = await datasource.getFeed();

    if (result is DataSuccess<List<PostDto>>) {
      final posts = result.data.map((e) => e.toDomain()).toList();

      return DataSuccess(posts);
    }

    return DataFailed(Exception('Error loading feed'));
  }
}
