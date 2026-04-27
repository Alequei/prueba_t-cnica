import 'package:example_solier/core/api/data_state.dart';
import 'package:example_solier/feature/feed/domain/entities/post.dart';
import 'package:example_solier/feature/feed/domain/usecases/get_feed.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'feed_state.dart';

part 'feed_event.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {

  FeedBloc(this.getFeed) : super(FeedLoading()) {
    on<OnLoadFeed>(_onLoad);
  }
  final GetFeed getFeed;

  Future<void> _onLoad(FeedEvent event, Emitter<FeedState> emit) async {
    emit(FeedLoading());

    final result = await getFeed();

    if (result is DataSuccess<List<Post>>) {
      final posts = result.data;

      if (posts.isEmpty) {
        emit(FeedEmpty());
      } else {
        emit(FeedSuccess(posts));
      }
    } else {
      emit(FeedFailure());
    }
  }
}
