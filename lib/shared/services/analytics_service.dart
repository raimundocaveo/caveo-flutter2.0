import '../models/faturamento_analytics_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import '../repositories/request.dart';
import 'http_entity_service.dart';

class AnalyticsService extends HttpEntityService<FaturamentoAnalytics> {
  AnalyticsService({ApiClient client}) : super(client: client, resource: "/fatura");
 
  Future<FaturamentoAnalytics> faturamentoPorMes({QueryParameters params}) async {
    print('xxx get analytics params='+params.toString());
    Request request = await prepareRequest("fatura/por-mes", params: params);
    dynamic response = await client.getSimple(request);
 
    FaturamentoAnalytics data = FaturamentoAnalytics.fromJson(response.data);
    return data;
  }

  @override
  FaturamentoAnalytics fromJson(Map<String, dynamic> json) {
    throw UnimplementedError();
  }
}
