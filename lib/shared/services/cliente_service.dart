import '../models/cliente_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class ClienteService extends HttpEntityService<Cliente> {
  late QueryParameters params;

  ClienteService({required ApiClient client}) : super(client: client, resource: '/servico/clientes');

  @override
  Cliente fromJson(Map<String, dynamic> json) {
    return Cliente.fromJson(json);
  }

  @override
  Future fetch(QueryParameters params) async {
    state = await fetchLessDataBody(params: params);
    if (state.isNotEmpty) notifyListeners();
  }

  Future<List<Cliente>> fetchRecentes({QueryParameters? params}) async {
    final request = await prepareRequest('servico/clientes-recentes');
    final dynamic response = await client.getSimple(request);

    final List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  Future<List<Cliente>> fetchAllClient() async {
    final request = await prepareRequest('servico/clientes');
    final dynamic response = await client.getSimple(request);
    final List<dynamic> rawList = response.data;

    return List<Cliente>.from(rawList.map((item) => fromJson(item)));
  }

  Future<List<Cliente>> searchClientName(String clientName) async {
    return fetchAllClient().then(
        (value) => value.where((element) => element.name!.toLowerCase().contains(clientName.toLowerCase())).toList());
  }

  void removeAll() {
    state = [];
    notifyListeners();
  }
}
