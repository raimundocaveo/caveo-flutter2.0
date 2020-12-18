import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class ServicoService extends HttpEntityService<Servico> {
  ServicoService({ApiClient client})
      : super(client: client, resource: "/servicos");

  Servico fromJson(Map<String, dynamic> json) {
    return Servico.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
