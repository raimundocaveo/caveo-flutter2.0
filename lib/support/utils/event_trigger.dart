import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';

import 'constants.dart';

enum Event {
  //Gerais
  login,
  inicio,
  visualizou_recuperar_senha,
  compartilhou_wallet,
  visualizou_balanco_mensal,
  visualizou_progresso_situacao_cadastro,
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
  visualizou_detalhe_nota_fiscal,
  cancelou_solicitacao_nota_fiscal,
  //Servico
  editou_servico,
  excluiu_servico,
  adicionou_servico,
  visualizou_servicos,
  visualizou_detalhe_servico,
}

class EventTrigger {
  static Future<void> triggerEvent({@required Event event, Map<String, Object> parameters}) async {
    final mixpanel = await Mixpanel.init(Constants.mixPanelToken, optOutTrackingDefault: false);

    mixpanel.track(event.name, properties: parameters);
    await FirebaseAnalytics.instance.logEvent(name: event.name, parameters: parameters);
  }
}
