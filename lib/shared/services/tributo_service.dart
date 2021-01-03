import 'package:caveo/shared/models/tributo_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class TributoService extends HttpEntityService<Tributo> {
  TributoService({ApiClient client})
      : super(client: client, resource: "/tributos");

  QueryParameters params;

  Tributo fromJson(Map<String, dynamic> json) {
    return Tributo.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
