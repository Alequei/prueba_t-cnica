import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';

import '../../../../core/api/data_state.dart';
import '../models/post_dto.dart';

class FeedMockDatasource {
  final Random _random = Random();

  Future<DataState<List<PostDto>>> getPosts() async {
    try {
      await Future.delayed(
        Duration(milliseconds: 300 + _random.nextInt(400)),
      );

      // 5% error simulado
      if (_random.nextDouble() < 0.05) {
        return DataFailed(Exception('Random error'));
      }

      final jsonString =
          await rootBundle.loadString('assets/mocks/posts.json');

      final decoded = jsonDecode(jsonString) as List;

      final posts = decoded
          .map((e) => PostDto.fromJson(e as Map<String, Object?>))
          .toList();

      return DataSuccess(posts);
    } catch (_) {
      return DataFailed(Exception('Unexpected error'));
    }
  }
}