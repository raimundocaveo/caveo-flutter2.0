import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class FaturaService extends HttpEntityService<Fatura> {
  FaturaService({ApiClient client})
      : super(client: client, resource: "/fatura");

  QueryParameters params;

  Fatura fromJson(Map<String, dynamic> json) {
    return Fatura.fromJson(json);
  }

  Future<bool> solicitarCancelamento(Fatura fatura) async {
    Request request = await prepareRequest("/faturas/${fatura.id}/cancelar");
    await client.post(request);
    return true;
  }

  Future<List<FaturasPorMes>> fetchPorMes({QueryParameters params}) async {
    Request request = await prepareRequest("fatura/por-mes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['faturado'] ?? [];
    List<FaturasPorMes> rows =
        (rawList.map((item) => FaturasPorMes.fromJson(item)).toList());

    return rows;
  }

  Future<List<Fatura>> fetchRecentes({QueryParameters params}) async {
    Request request = await prepareRequest("/fatura/faturas-recentes");
    dynamic response = await client.getSimple(request);
    List<dynamic> rawList = response.data['data'];
    return (rawList.map((item) => fromJson(item)).toList());
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
