import 'data_state.dart';

abstract class ApiClient {
  Future<DataState<T>> get<T>(String endpoint);
  Future<DataState<T>> post<T>(String endpoint, body);
}