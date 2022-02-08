import '../models/servico_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import '../repositories/request.dart';
import 'http_entity_service.dart';

class ServicoService extends HttpEntityService<Servico> {
  ServicoService({ApiClient client}) : super(client: client, resource: "/servico");

  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }

  Future<List<ServicosPorMes>> fetchPorMes({QueryParameters params}) async {
    Request request = await prepareRequest("/servico/por-mes");
    dynamic response = await client.getSimple(request);

    List<dynamic> rawList = response.data['data'] ?? [];
    List<ServicosPorMes> rows = (rawList.map((item) => ServicosPorMes.fromJson(item)).toList());
    return rows;
  }

  Future<List<Servico>> fetchRecentes({QueryParameters params}) async {
    Request request = await prepareRequest("/servico/servicos-recentes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
