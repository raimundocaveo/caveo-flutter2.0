import 'package:caveo/shared/models/subtipo_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class SubtipoService extends HttpEntityService<Subtipo> {
  SubtipoService({ApiClient client}) : super(client: client, resource: "/servico/subtipos-servico");

  Subtipo fromJson(Map<String, dynamic> json) {
    return Subtipo.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
