import '../models/tributo_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class TributoService extends HttpEntityService<Tributo> {
  TributoService({ApiClient client}) : super(client: client, resource: '/tributos');

  QueryParameters params;

  @override
  Tributo fromJson(Map<String, dynamic> json) {
    return Tributo.fromJson(json);
  }

  @override
  Future<void> fetch(QueryParameters params) async {
    state = await fetchLessDataBody(params: params);
    if (state.isNotEmpty) notifyListeners();
  }

  void removeAll() {
    state = null;
    notifyListeners();
  }
}
