import '../models/subtipo_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class SubtipoService extends HttpEntityService<Subtipo> {
  SubtipoService({ApiClient client}) : super(client: client, resource: '/servico/subtipos-servico');

  @override
  Subtipo fromJson(Map<String, dynamic> json) {
    return Subtipo.fromJson(json);
  }

  @override
  Future fetch(QueryParameters params) async {
    state = await fetchLessDataBody(params: params);
    if (state.isNotEmpty) notifyListeners();
  }

  @override
  Future<List<Subtipo>> list({QueryParameters params}) async {
    if (state.isEmpty || (params != null && lastUsedParameters != null && !params.equals(lastUsedParameters))) {
      final request = await prepareRequest(resource, params: params);
      final response = await client.getAll(request);
      final List rawList = response;

      state = rawList.map((item) => fromJson(item)).toList();
      if (state.isNotEmpty) notifyListeners();
    }

    return state;
  }

  void removeAll() {
    state = null;
    notifyListeners();
  }
}
