import 'dart:collection';

import '../models/servico_model.dart';
import '../models/servicos/sugestao_servico_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import '../repositories/request.dart';
import '../utils/date_format_utils.dart';
import 'http_entity_service.dart';

class ServicoService extends HttpEntityService<Servico> {
  ServicoService({ApiClient client}) : super(client: client, resource: '/servico');

  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }

  Future<List<ServicosPorMes>> fetchPorMes({QueryParameters params}) async {
    Request request = await prepareRequest('/servico/por-mes');
    dynamic response = await client.getSimple(request);

    List<dynamic> rawList = response.data['data'] ?? [];
    List<ServicosPorMes> rows =
        (rawList.map((item) => ServicosPorMes.fromJson(item)).toList());
    return rows;
  }

  Future<List<Servico>> fetchRecentes({QueryParameters params}) async {
    Request request = await prepareRequest('/servico/servicos-recentes');
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  Future<List<Servico>> fetchCalendario() async {
    Request request = await prepareRequest('/servico/calendario');
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['servicos'];
    return (rawList.map((item) => Servico.fromJson(item)).toList());
  }

  Future<List<Servico>> fetchAllServices() async {
    Request request = await prepareRequest('/servico');
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'];

    return (rawList.map((item) => fromJson(item)).toList());
  }

  Future<List<SugestaoServico>> fetchAllSuggestionServices() async {
    final request = await prepareRequest('/servico/sugestoes');
    final response = await client.getSimple(request);
    final List<dynamic> rawList = response.data;
    return (rawList.map((item) => SugestaoServico.fromJson(item)).toList());
  }

  Future<bool> deleteSuggestionTag(int id) async {
    try {
      final request = await prepareRequest('/servico/sugestoes', body: {'id': id});
      final response = await client.deleteSimple(request);
      return response.statusCode == 200;
    } on Exception catch (e) {
      return false;
    }
  }

  Future<bool> insertSuggestionTag(String name) async {
    final allSuggestions = await fetchAllSuggestionServices();
    final listSuggestion = allSuggestions.map((e) => e.name);

    final tagNotExists = listSuggestion.fold<bool>(true, ((previousValue, element) {
      if (element.contains(name)) return false;
      return previousValue;
    }));

    if (tagNotExists && name != '') {
      final request = await prepareRequest('/servico/sugestoes', body: {'name': name});
      final response = await client.post(request);
      return response.statusCode == 200;
    }
    return false;
  }

  Future<List<Servico>> searchServiceByClientName(String clientName) async {
    return fetchAllServices().then((value) =>
        value.where((element) => element.cliente.nome.toLowerCase().contains(clientName.toLowerCase())).toList());
  }
}
