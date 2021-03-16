import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class FaturaService extends HttpEntityService<Fatura> {
  FaturaService({ApiClient client})
      : super(client: client, resource: "/faturas");

  QueryParameters params;

  Fatura fromJson(Map<String, dynamic> json) {
    return Fatura.fromJson(json);
  }

  Future<bool> solicitarCancelamento(Fatura fatura) async {
    // TODO - Implementar solicitacao de cancelamento no backend
    await Future.delayed(Duration(seconds: 2));
    return true;
  }

  Future<List<FaturasPorMes>> fetchPorMes({QueryParameters params}) async {
    Request request = await prepareRequest("/faturas/por-mes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'] ?? [];
    List<FaturasPorMes> rows =
        (rawList.map((item) => FaturasPorMes.fromJson(item)).toList());
    return rows;
  }

  Future<List<Fatura>> fetchRecentes({QueryParameters params}) async {
    Request request = await prepareRequest("/faturas/faturas-recentes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
