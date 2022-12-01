import 'package:dio/dio.dart';

import '../models/cep_info_model.dart';
import '../models/cnpj_info_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/request.dart';

class FerramentaService {
  final ApiClient client;

  FerramentaService({required this.client});

  Future<CNPJInfo> consultarCNPJ(String cnpj) async {
    final request = Request(resource: 'ferramentas/consultar-cnpj/$cnpj');
    final Response response;
    try {
      response = await client.getSimple(request);
      return CNPJInfo.fromJson(response.data);
    } on DioError catch (e) {
      final companyNotExist = e.response?.data['message'];
      return CNPJInfo(nome: companyNotExist);
    }
  }

  Future<CEPInfo> consultarCEP(String cep) async {
    try {
      final value = cep.replaceAll(RegExp('[^0-9]'), '');
      final request = Request(resource: 'ferramentas/consultar-cep/$value');
      final response = await client.getSimple(request);
      return CEPInfo.fromJson(response.data);
    } on Exception {
      return CEPInfo(nome: 'Ausente', cep: 'xxxxx-xxx');
    }
  }
}
