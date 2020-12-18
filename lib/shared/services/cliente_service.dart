import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class ClienteService extends HttpEntityService<Cliente> {
  ClienteService({ApiClient client})
      : super(client: client, resource: "/clientes");

  QueryParameters params;

  Cliente fromJson(Map<String, dynamic> json) {
    return Cliente.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
