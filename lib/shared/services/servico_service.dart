import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class ServicoService extends HttpEntityService<Servico> {
  ServicoService({ApiClient client})
      : super(client: client, resource: "/servico");

  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }

  Future<List<ServicosPorMes>> fetchPorMes({QueryParameters params}) async {
    Request request = await prepareRequest("/servico/por-mes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'] ?? [];
    List<ServicosPorMes> rows =
        (rawList.map((item) => ServicosPorMes.fromJson(item)).toList());
    return rows;
  }

  Future<List<Servico>> fetchRecentes({QueryParameters params}) async {
    Request request = await prepareRequest("/servico/servicos-recentes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  Future<List<Servico>> searchServiceByClientName(String filter) async {
    Request request = await prepareRequest("/servico");
    dynamic response = await client.getSimple(request);

    List<dynamic> rawList = response.data['data'];
    List<Servico> filterList = rawList.map((item) => fromJson(item)).toList();
    List<Servico> filtered = filterList
        .where((element) =>
            element.cliente.nome.toLowerCase().contains(filter.toLowerCase()))
        .toList();

    return filtered;
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
