import 'package:example_solier/feature/feed/domain/entities/post.dart';

enum StateStatus { none, loading, success, failure }

sealed class FeedState {}

class FeedLoading extends FeedState {}

class FeedSuccess extends FeedState {

  FeedSuccess(this.posts);
  final List<Post> posts;
}

class FeedEmpty extends FeedState {}

class FeedFailure extends FeedState {}
