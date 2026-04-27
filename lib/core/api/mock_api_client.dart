import 'package:example_solier/core/api/api_client.dart';

import 'data_state.dart';

class MockApiClient implements ApiClient {
  @override
  Future<DataState<T>> get<T>(String endpoint) async {
    return throw UnimplementedError();
  }

  @override
  Future<DataState<T>> post<T>(String endpoint, body) async {
    return throw UnimplementedError();
  }
}
