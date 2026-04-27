part of 'feed_bloc.dart';

sealed class FeedEvent {}

class OnLoadFeed extends FeedEvent {}

class OnRefreshFeed extends FeedEvent {}
