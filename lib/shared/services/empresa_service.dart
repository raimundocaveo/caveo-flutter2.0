import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class EmpresaService extends HttpEntityService<Empresa> {
  EmpresaService({ApiClient client})
      : super(client: client, resource: "/empresas");

  QueryParameters params;

  Empresa fromJson(Map<String, dynamic> json) {
    return Empresa.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
