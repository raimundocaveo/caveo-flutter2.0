import '../models/empresa_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class EmpresaService extends HttpEntityService<Empresa> {
  late QueryParameters params;

  EmpresaService({required ApiClient client}) : super(client: client, resource: '/empresa');

  @override
  Empresa fromJson(Map<String, dynamic> json) {
    return Empresa.fromJson(json);
  }

  void removeAll() {
    state = [];
    notifyListeners();
  }
}
