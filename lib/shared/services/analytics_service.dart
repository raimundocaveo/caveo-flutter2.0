
// class AnalyticsService extends HttpEntityService<FaturamentoAnalytics> {
//   late FaturamentoAnalytics _cacheFaturamentoChart;

//   AnalyticsService({required ApiClient client}) : super(client: client, resource: '/fatura');

//   Future<FaturamentoAnalytics> faturamentoPorMes({QueryParameters? params, bool force = false}) async {
//     if (params!.equals(lastUsedParameters)) {
//       return _cacheFaturamentoChart;
//     }
//     final request = await prepareRequest('fatura/por-mes', params: params);
//     final response = await client.getSimple(request);

//     if (response.statusCode == 200) {
//       final data = FaturamentoAnalytics.fromJson(response.data);
//       _cacheFaturamentoChart = data;
//       return _cacheFaturamentoChart;
//     }
//     return FaturamentoAnalytics();
//   }

//   void clearCache() {
//     _cacheFaturamentoChart = FaturamentoAnalytics();
//   }

//   @override
//   FaturamentoAnalytics fromJson(Map<String, dynamic> json) {
//     throw UnimplementedError();
//   }
// }
