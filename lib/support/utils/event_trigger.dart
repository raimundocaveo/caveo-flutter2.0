import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';

import 'constants.dart';

enum Event {
  //Gerais
  login,
  inicio,
  atualizou_grafico,
  compartilhou_wallet,
  visualizou_documentos,
  visualizou_balanco_mensal,
  visualizou_recuperar_senha,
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
  clicou_no_link_de_suporte_tributos,
  //Notas Fiscais
  solicitou_nota_fiscal,
  visualizou_notas_fiscais,
  tentou_cancelar_nota_fiscal,
  tentou_solicitar_nota_fiscal,
  visualizou_detalhe_nota_fiscal,
  cancelou_solicitacao_nota_fiscal,
  visualizou_notas_fiscais_listagem,
  //Servico
  editou_servico,
  excluiu_servico,
  adicionou_servico,
  visualizou_servicos,
  visualizou_detalhe_servico,
  visualizou_servicos_listagem,
  //Calendário
  visualizou_calendario,
  //Fatura
  duplicou_fatura,
  tentou_duplicar_fatura,
  //Assinatura
  visualizou_assinatura,
  //Coleta de documentos
  iniciou_coleta_documentos,
  finalizou_coleta_documentos,
  visualizou_coleta_documentos,
  //Cadastro
  acessou_fluxo_cadastro,
  //Carteira de Documentos
  visualizou_carteira,
  excluiu_doc_pessoal,
  excluiu_doc_empresa,
  adicionou_doc_pessoal,
  adicionou_doc_empresa,
  clicou_add_doc_carteira,
  visualizou_declaracoes,
  visualizou_holerite,
  visualizou_renovacao_assinatura,
  clicou_em_assinar_novamente,
  clicou_em_assinar_depois,
  // AGENDAMENTO ASSINATURA DIGITAL
  iniciou_agendamento_assinatura_digital,
  finalizou_agendamento_assinatura_digital,
  //Ajuda
  clicou_em_tooltip,
  //NPS
  visualizou_solicitacao_nps,
  clicou_nao_avaliar_nps,
  visualizou_formulario_nps,
  enviou_resposta_nps,
  // CERTIFICADO DIGITAL
  clicou_em_emitir_certificado_digital,

  // ONBOARDING
  visualizou_etapas_processo_inicio,
  clicou_enviar_documentacao,
  visualizou_enviar_documentacao,
  selecionou_rg,
  selecionou_cnh,
  clicou_tirar_foto_cnh,
  clicou_selecionar_arquivo_cnh,
  clicou_modal_selecionar_arquivo_cnh,
  clicou_tirar_foto_rg,
  visualizou_pagina_documento_erro,
  visualizou_modal_documento_erro,
  visualizou_documento_validado,
  visualizou_enviar_reconhecimento_facial,
  clicou_enviar_reconhecimento_facial,
  visualizou_revisao_dados_pessoais,
  clicou_confirmar_dados_pessoais,
  visualizou_revisao_dados_empresa,
  clicou_confirmar_dados_empresa,
  clicou_confirmar_condicao_ev
}

class EventTrigger {
  static Future<void> triggerEvent({
    required Event event,
    Map<String, Object?>? parameters,
    String? name,
    String? email,
    String? company,
    String? id,
  }) async {
    final mixpanel = await Mixpanel.init(Constants.mixPanelToken);

    if (!kDebugMode) {
      if (name != null && email != null) {
        final distinctId = await mixpanel.getDistinctId();
        mixpanel.identify(id ?? distinctId);

        mixpanel.getPeople().set('name', name);
        mixpanel.getPeople().set('\$email', email);
        mixpanel.getPeople().set('\$company', company);
      }

      mixpanel.track(event.name, properties: parameters);
      await FirebaseAnalytics.instance.logEvent(name: event.name, parameters: parameters);
      await FirebaseInAppMessaging.instance.triggerEvent(event.name);
    }
  }
}
