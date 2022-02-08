import 'package:caveo/shared/models/forma_recebimento.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class FormaRecebimentoService extends HttpEntityService<FormaRecebimento> {
  FormaRecebimentoService({ApiClient client}) : super(client: client, resource: "/servico/formas-recebimento");

  FormaRecebimento fromJson(Map<String, dynamic> json) {
    return FormaRecebimento.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
