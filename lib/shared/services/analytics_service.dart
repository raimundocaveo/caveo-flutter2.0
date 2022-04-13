import '../models/faturamento_analytics_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import '../repositories/request.dart';
import 'http_entity_service.dart';

class AnalyticsService extends HttpEntityService<FaturamentoAnalytics> {
  AnalyticsService({ApiClient client}) : super(client: client, resource: '/fatura');
  FaturamentoAnalytics _cacheFaturamentoChart;

  Future<FaturamentoAnalytics> faturamentoPorMes({QueryParameters params, bool force = false}) async {
    if (_cacheFaturamentoChart != null && !force) {
      return _cacheFaturamentoChart;
    }
    final request = await prepareRequest('fatura/por-mes', params: params);
    final response = await client.getSimple(request);

    if (response.statusCode == 200) {
      final data = FaturamentoAnalytics.fromJson(response.data);
      _cacheFaturamentoChart = data;
      return _cacheFaturamentoChart;
    }
    return FaturamentoAnalytics();
  }

  @override
  FaturamentoAnalytics fromJson(Map<String, dynamic> json) {
    throw UnimplementedError();
  }
}
