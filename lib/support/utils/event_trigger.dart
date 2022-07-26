import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

enum Event {
  //Gerais
  login,
  inicio,
  visualizou_recuperar_senha,
  //Clientes
  excluiu_cliente,
  cadastrou_cliente,
  visualizou_clientes,
  //Perfil
  editou_CRM,
  editou_telefone,
  visualizou_ajuda,
  visualizou_perfil,
  visualizou_minha_conta,
  visualizou_dados_bancarios,
  //Imposto
  gerou_boleto,
  copiar_codigo,
  visualizou_impostos,
  visualizou_detalhe_imposto,
  //Notas Fiscais
  visualizou_notas_fiscais,
  Visualizou_Detalhe_Nota_Fiscal,
  cancelou_solicitacao_nota_fiscal,
  //Servico
  editou_servico,
  excluiu_servico,
  adicionou_servico,
  visualizou_servicos,
  visualizou_detalhe_servico,
}

class EventTrigger {
  static void triggerEvent({@required Event event, Map<String, Object> parameters}) {
    FirebaseAnalytics.instance.logEvent(name: event.name, parameters: parameters);
  }
}
