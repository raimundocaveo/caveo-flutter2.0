import '../models/tipo_model.dart';
import '../repositories/apiclient.dart';
import 'http_entity_service.dart';

class TipoService extends HttpEntityService<Tipo> {
  TipoService({ApiClient client}) : super(client: client, resource: '/servico/tipos-servico');

  Tipo fromJson(Map<String, dynamic> json) {
    return Tipo.fromJson(json);
  }

  void removeAll() {
    state = null;
    notifyListeners();
  }
}
