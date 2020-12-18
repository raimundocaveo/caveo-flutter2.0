import 'package:caveo/shared/models/cep_info_model.dart';
import 'package:caveo/shared/models/cnpj_info_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:dio/dio.dart';

class FerramentaService {
  final ApiClient client;

  FerramentaService({this.client});

  Future<CNPJInfo> consultarCNPJ(String cnpj) async {
    final value = int.parse(cnpj.replaceAll(RegExp('[^0-9]'), ''));
    Request request = Request(resource: "ferramentas/consultar-cnpj/$value");
    Response response = await client.getSimple(request);
    return CNPJInfo.fromJson(response.data);
  }

  Future<CEPInfo> consultarCEP(String cep) async {
    final value = int.parse(cep.replaceAll(RegExp('[^0-9]'), ''));
    Request request = Request(resource: "ferramentas/consultar-cep/$value");
    Response response = await client.getSimple(request);
    return CEPInfo.fromJson(response.data);
  }
}
