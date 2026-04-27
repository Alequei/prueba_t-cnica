import 'package:example_solier/feature/feed/domain/repositories/feed_repository_impl.dart';
import 'package:example_solier/feature/feed/infrastructure/datasources/feed_datasource.dart';

import '../../feature/feed/infrastructure/datasources/feed_mock_datasource.dart';
import '../../feature/feed/domain/usecases/get_feed.dart';
import '../../feature/feed/presentation/bloc/feed_bloc.dart';

class InjectionContainer {
  late final FeedMockDatasource feedDatasource;
  late final FeedRepositoryImpl feedRepository;
  late final GetFeed getFeed;
  late final FeedBloc feedBloc;

  void init() {
    feedDatasource = FeedMockDatasource();

    feedRepository = FeedRepositoryImpl(feedDatasource as FeedDatasource);

    getFeed = GetFeed(feedRepository);

    feedBloc = FeedBloc(getFeed);
  }
}
