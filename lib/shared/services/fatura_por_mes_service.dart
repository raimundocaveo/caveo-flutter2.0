import '../models/fatura_model.dart';
import '../repositories/apiclient.dart';
import 'http_entity_service.dart';

class FaturaPorMesService extends HttpEntityService<FaturasPorMes> {
  FaturaPorMesService({required ApiClient client}) : super(client: client, resource: '/fatura/por-mes');

  @override
  FaturasPorMes fromJson(Map<String, dynamic> json) {
    return FaturasPorMes.fromJson(json);
  }
}
