import '../models/empresa_model.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class EmpresaService extends HttpEntityService<Empresa> {
  late QueryParameters params;

  EmpresaService({required super.client}) : super(resource: '/empresa');

  @override
  Empresa fromJson(Map<String, dynamic> json) {
    return Empresa.fromJson(json);
  }

  void removeAll() {
    state = [];
    notifyListeners();
  }
}
