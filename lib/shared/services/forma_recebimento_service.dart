import '../models/forma_recebimento.dart';
import '../repositories/apiclient.dart';
import 'http_entity_service.dart';

class FormaRecebimentoService extends HttpEntityService<FormaRecebimento> {
  FormaRecebimentoService({required ApiClient client}) : super(client: client, resource: '/servico/formas-recebimento');

  @override
  FormaRecebimento fromJson(Map<String, dynamic> json) {
    return FormaRecebimento.fromJson(json);
  }
}
