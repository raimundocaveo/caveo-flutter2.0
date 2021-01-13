import 'package:caveo/shared/models/forma_recebimento.dart';
import 'package:caveo/shared/models/meio_pagamento.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/services/http_entity_service.dart';

class MeioPagamentoService extends HttpEntityService<MeioPagamento> {
  MeioPagamentoService({ApiClient client})
      : super(client: client, resource: "/meios-pagamento");

  MeioPagamento fromJson(Map<String, dynamic> json) {
    return MeioPagamento.fromJson(json);
  }

  void removeAll() {
    this.state = null;
    notifyListeners();
  }
}
