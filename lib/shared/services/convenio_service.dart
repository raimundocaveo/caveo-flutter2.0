import '../models/servico_model.dart';
import '../repositories/apiclient.dart';
import 'http_entity_service.dart';

class ConvenioService extends HttpEntityService<Servico> {
  ConvenioService({required ApiClient client}) : super(client: client, resource: '/convenio');

  @override
  Servico fromJson(Map<String, dynamic> json) {
    // TODO: implement fromJson
    throw UnimplementedError();
  }
}
