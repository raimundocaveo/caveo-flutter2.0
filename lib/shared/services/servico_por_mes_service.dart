import '../models/servico_model.dart';
import '../repositories/apiclient.dart';
import 'http_entity_service.dart';

class ServicoPorMesService extends HttpEntityService<Servico> {
  ServicoPorMesService({required ApiClient client}) : super(client: client, resource: '/servico/por-mes');

  @override
  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }
}
