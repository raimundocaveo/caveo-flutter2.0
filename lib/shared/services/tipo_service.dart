import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class TipoService extends HttpEntityService<Tipo> {
  TipoService({ApiClient client}) : super(client: client, resource: "/servico/tipos-servico");

  Tipo fromJson(Map<String, dynamic> json) {
    return Tipo.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
