import '../models/subtipo_model.dart';
import '../repositories/apiclient.dart';
import 'http_entity_service.dart';

class SubtipoService extends HttpEntityService<Subtipo> {
  SubtipoService({ApiClient client}) : super(client: client, resource: '/servico/subtipos-servico');


  Subtipo fromJson(Map<String, dynamic> json) {
    return Subtipo.fromJson(json);
  }

  void removeAll() {
    state = null;
    notifyListeners();
  }
}
