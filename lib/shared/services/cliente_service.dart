import '../models/cliente_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import '../repositories/request.dart';
import 'http_entity_service.dart';

class ClienteService extends HttpEntityService<Cliente> {
  ClienteService({ApiClient client})
      : super(client: client, resource: "/servico/clientes");

  QueryParameters params;
  String filterClientName = '';

  Cliente fromJson(Map<String, dynamic> json) {
    return Cliente.fromJson(json);
  }

  Future<List<Cliente>> fetchRecentes({QueryParameters params}) async {
    Request request = await prepareRequest("/servico/clientes-recentes");
    dynamic response = await client.getSimple(request);

    List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  Future<List<Cliente>> searchClientName() async {
    Request request = await prepareRequest("/servico/clientes");
    dynamic response = await client.getSimple(request);

    List<dynamic> rawList = response.data['data'];
    List<Cliente> filterList = rawList.map((item) => fromJson(item)).toList();
    List<Cliente> filtered = filterList
        .where((element) => element.nome
            .toLowerCase()
            .contains(this.filterClientName.toLowerCase()))
        .toList();
    filterClientName = '';

    if (filtered.length > 0) return filtered;

    return filterList;
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
