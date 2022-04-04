import 'package:dio/dio.dart';

import '../models/cep_info_model.dart';
import '../models/cnpj_info_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/request.dart';

class FerramentaService {
  final ApiClient client;

  FerramentaService({this.client});

  Future<CNPJInfo> consultarCNPJ(String cnpj) async {
    final request = Request(resource: 'ferramentas/consultar-cnpj/$cnpj');
    final response = await client.getSimple(request);
    return CNPJInfo.fromJson(response.data);
  }

  Future<CEPInfo> consultarCEP(String cep) async {
    try {
      final value = cep.replaceAll(RegExp('[^0-9]'), '');
      final request = Request(resource: 'ferramentas/consultar-cep/$value');
      final response = await client.getSimple(request);
      return CEPInfo.fromJson(response.data);
    } on Exception catch (e) {
      return CEPInfo(nome: 'Ausente', cep: 'xxxxx-xxx');
    }
  }
}
