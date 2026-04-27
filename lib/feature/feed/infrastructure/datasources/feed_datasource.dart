import 'package:example_solier/core/api/api_client.dart';
import 'package:example_solier/core/api/data_state.dart';
import 'package:example_solier/feature/feed/infrastructure/models/post_dto.dart';

class FeedDatasource {

  FeedDatasource(this.api);
  final ApiClient api;

  Future<DataState<List<PostDto>>> getFeed() async {
    return await api.get('/feed');
  }
}
