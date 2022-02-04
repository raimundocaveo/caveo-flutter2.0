import 'package:caveo/shared/models/faturamento_analytics_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class AnalyticsService extends HttpEntityService<FaturamentoAnalytics> {
  AnalyticsService({ApiClient client}) : super(client: client, resource: "/fatura");
  // AnalyticsService({ApiClient client}) : super(client: client, resource: "/analytics");

  Future<FaturamentoAnalytics> faturamentoPorMes({QueryParameters params}) async {
    // Request request = await prepareRequest("/analytics/faturamento-por-mes", params: params);
    Request request = await prepareRequest("/fatura/por-mes", params: params);
    dynamic response = await client.getSimple(request);
    FaturamentoAnalytics data = FaturamentoAnalytics.fromJson(response.data);
    return data;
  }

  @override
  FaturamentoAnalytics fromJson(Map<String, dynamic> json) {
    throw UnimplementedError();
  }
}
