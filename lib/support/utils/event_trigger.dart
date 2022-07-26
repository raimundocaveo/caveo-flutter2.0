import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

enum Event {
  //Gerais
  login,
  inicio,
  visualizou_recuperar_senha,
  //Clientes
  visualizou_clientes,
  cadastrou_cliente,
  excluiu_cliente,
  //Perfil
  visualizou_perfil,
  visualizou_minha_conta,
  visualizou_dados_bancarios,
  visualizou_ajuda,
  editou_telefone,
  editou_CRM,
  //Imposto

}

class EventTrigger {
  static void triggerEvent({@required Event event, Map<String, Object> parameters}) {
    FirebaseAnalytics.instance.logEvent(name: event.name, parameters: parameters);
  }
}
