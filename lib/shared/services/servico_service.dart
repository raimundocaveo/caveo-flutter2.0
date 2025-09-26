import 'package:flutter/foundation.dart';

import '../models/servico_model.dart';
import '../models/servicos/sugestao_servico_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class ServicoService extends HttpEntityService<Servico> {
  ServicoService({required ApiClient client}) : super(client: client, resource: '/servico');

  @override
  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }

  @override
  Future fetch(QueryParameters params) async {
    final request = await prepareRequest('servico/filtros', params: params);
    final dynamic response = await client.getSimple(request);
    final List<dynamic> rawList = response.data['services'];

    state = rawList.map((item) {
      item.addAll({'enterprise': response.data['enterprise']});

      return fromJson(item);
    }).toList();

    if (state.isNotEmpty) notifyListeners();
  }

  @override
  Future<List<Servico>> list({QueryParameters? params}) async {
    if (state.isEmpty || (params != null && !params.equals(lastUsedParameters!))) {
      final request = await prepareRequest('servico/filtros', params: params);
      final dynamic response = await client.getSimple(request);
      final List<dynamic> rawList = response.data['services'];

      state = (rawList.map((item) {
        item.addAll({'enterprise': response.data['enterprise']});

        return fromJson(item);
      }).toList());

      if (state.isNotEmpty) notifyListeners();
    }

    return state;
  }

  Future<List<ServicosPorMes>> fetchPorMes({QueryParameters? params}) async {
    final request = await prepareRequest('servico/por-mes');
    final dynamic response = await client.getSimple(request);
    final List<dynamic> rawList = response.data ?? [];
    final rows = (rawList.map((item) => ServicosPorMes.fromJson(item)).toList());

    return rows;
  }

  Future<List<Servico>> fetchRecentes({QueryParameters? params}) async {
    final request = await prepareRequest('servico/servicos-recentes');
    final dynamic response = await client.getSimple(request);
    final List<dynamic> rawList = response.data['services'];

    return (rawList.map((item) {
      item.addAll({'enterprise': response.data['enterprise']});

      return fromJson(item);
    }).toList());
  }

  Future<List<Servico>> fetchAllServices() async {
    final request = await prepareRequest('servico');
    final dynamic response = await client.getSimple(request);
    final List<dynamic> rawList = response.data['services'];

    return (rawList.map((item) {
      item.addAll({'enterprise': response.data['enterprise']});

      return fromJson(item);
    }).toList());
  }

  Future<List<SugestaoServico>> fetchAllSuggestionServices() async {
    final request = await prepareRequest('servico/sugestoes');
    final response = await client.getSimple(request);
    final List<dynamic> rawList = response.data;
    return (rawList.map((item) => SugestaoServico.fromMap(item)).toList());
  }

  Future<bool> deleteSuggestionTag(int id) async {
    try {
      final request = await prepareRequest('servico/sugestoes/$id');
      final response = await client.deleteSimple(request);
      return response.statusCode == 200;
    } on Exception catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return false;
    }
  }

  Future<bool> insertSuggestionTag(String name) async {
    final allSuggestions = await fetchAllSuggestionServices();
    final listSuggestion = allSuggestions.map((e) => e.name);

    final tagNotExists = listSuggestion.fold<bool>(true, ((previousValue, element) {
      if (element!.contains(name)) return false;
      return previousValue;
    }));

    if (tagNotExists && name != '') {
      final request = await prepareRequest('servico/sugestoes', body: {'title': name});
      final response = await client.post(request);
      return response.statusCode == 200;
    }
    return false;
  }

  Future<List<Servico>> searchServiceByClientName(String clientName) async {
    return fetchAllServices().then((value) =>
        value.where((element) => element.cliente!.name.toLowerCase().contains(clientName.toLowerCase())).toList());
  }
}
