sealed class DataState<T> {}

class DataSuccess<T> extends DataState<T> {
  DataSuccess(this.data);
  final T data;
}

class DataFailed<T> extends DataState<T> {
  DataFailed(this.exception);
  final Exception exception;
}
