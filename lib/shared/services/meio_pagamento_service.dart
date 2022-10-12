import '../models/meio_pagamento.dart';
import '../repositories/apiclient.dart';
import 'http_entity_service.dart';

class MeioPagamentoService extends HttpEntityService<MeioPagamento> {
  MeioPagamentoService({required ApiClient client}) : super(client: client, resource: '/servico/meios-pagamento');

  @override
  MeioPagamento fromJson(Map<String, dynamic> json) {
    return MeioPagamento.fromJson(json);
  }
}
