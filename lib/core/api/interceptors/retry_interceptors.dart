import 'dart:async';

class RetryInterceptor {
  Completer<void>? _refreshCompleter;

  Future<void> refreshToken() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    _refreshCompleter = Completer();

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      _refreshCompleter!.complete();
    } catch (e) {
      _refreshCompleter!.completeError(e);
    } finally {
      _refreshCompleter = null;
    }
  }
}