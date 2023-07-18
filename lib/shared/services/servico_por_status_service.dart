import '../models/servico_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class ServicoPorStatusService extends HttpEntityService<Servico> {
  ServicoPorStatusService({required ApiClient client}) : super(client: client, resource: '/servico/por-status');

  @override
  Future fetch(QueryParameters params) async {
    state = await fetchLessDataBody(params: params);
    if (state.isNotEmpty) notifyListeners();
  }

  @override
  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }
}
