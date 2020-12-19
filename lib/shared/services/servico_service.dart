import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class ServicoService extends HttpEntityService<Servico> {
  ServicoService({ApiClient client})
      : super(client: client, resource: "/servicos");

  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }

  Future<List<ServicosPorMes>> fetchPorMes({QueryParameters params}) async {
    Request request = await prepareRequest("/servicos/por-mes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'] ?? [];
    List<ServicosPorMes> rows = (rawList.map((item) => ServicosPorMes.fromJson(item)).toList());
    return rows;
  }

  Future<List<Servico>> fetchRecentes({QueryParameters params}) async {
    Request request = await prepareRequest("/servicos/servicos-recentes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
