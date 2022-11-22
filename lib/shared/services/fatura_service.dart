import '../models/fatura_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class FaturaService extends HttpEntityService<Fatura> {
  late QueryParameters params;

  FaturaService({required ApiClient client}) : super(client: client, resource: '/fatura');

  @override
  Fatura fromJson(Map<String, dynamic> json) {
    return Fatura.fromJson(json);
  }

  Future<bool> resendData(Fatura fatura) async {
    final request = await prepareRequest('fatura/reenviar');
    await client.postParams(request, fatura.id!);
    return true;
  }

  Future<bool> solicitarCancelamento(Fatura fatura) async {
    final request = await prepareRequest('/fatura/cancelar');
    await client.patch(request, fatura.id!);
    return true;
  }

  Future<List<FaturasPorMes>> fetchPorMes({QueryParameters? params}) async {
    final request = await prepareRequest('fatura/por-mes');
    final dynamic response = await client.getSimple(request);
    final List<dynamic> rawList = response.data['faturado'] ?? [];
    final rows = (rawList.map((item) => FaturasPorMes.fromJson(item)).toList());

    return rows;
  }

  Future<List<Fatura>> fetchRecentes({QueryParameters? params}) async {
    final request = await prepareRequest('fatura/faturas-recentes');
    final dynamic response = await client.getSimple(request);
    final List<dynamic> rawList = response.data['invoices'];

    return (rawList.map((item) {
      item.addAll({'enterprise': response.data['enterprise']});
      return fromJson(item);
    }).toList());
  }
}
