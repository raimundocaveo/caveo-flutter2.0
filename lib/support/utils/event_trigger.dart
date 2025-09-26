import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';

import 'constants.dart';

enum Event {
  //Gerais
  login,
  inicio,
  atualizouGrafico,
  compartilhouWallet,
  visualizouDocumentos,
  visualizouBalancoMensal,
  visualizouRecuperarSenha,
  visualizouProgressoSituacaoCadastro,
  //Clientes
  excluiuCliente,
  cadastrouCliente,
  visualizouClientes,
  //Perfil
  editouCRM,
  editouTelefone,
  visualizouAjuda,
  visualizouPerfil,
  visualizouMinhaConta,
  visualizouDadosBancarios,
  //Imposto
  gerouBoleto,
  copiarCodigo,
  visualizouImpostos,
  visualizouDetalheImposto,
  clicouNoLinkDeSuporteTributos,
  //Notas Fiscais
  solicitouNotaFiscal,
  visualizouNotasFiscais,
  tentouCancelarNotaFiscal,
  tentouSolicitarNotaFiscal,
  visualizouDetalheNotaFiscal,
  cancelouSolicitacaoNotaFiscal,
  visualizouNotasFiscaisListagem,
  //Servico
  editouServico,
  excluiuServico,
  adicionouServico,
  visualizouServicos,
  visualizouDetalheServico,
  visualizouServicosListagem,
  //Calendário
  visualizouCalendario,
  //Fatura
  duplicouFatura,
  tentouDuplicarFatura,
  //Assinatura
  visualizouAssinatura,
  //Coleta de documentos
  iniciouColetaDocumentos,
  finalizouColetaDocumentos,
  visualizouColetaDocumentos,
  //Cadastro
  acessouFluxoCadastro,
  //Carteira de Documentos
  visualizouCarteira,
  excluiuDocPessoal,
  excluiuDocEmpresa,
  adicionouDocPessoal,
  adicionouDocEmpresa,
  clicouAddDocCarteira,
  visualizouDeclaracoes,
  visualizouHolerite,
  visualizouRenovacaoAssinatura,
  clicouEmAssinarNovamente,
  clicouEmAssinarDepois,
  // AGENDAMENTO ASSINATURA DIGITAL
  iniciouAgendamentoAssinaturaDigital,
  finalizouAgendamentoAssinaturaDigital,
  //Ajuda
  clicouEmTooltip,
  //NPS
  visualizouSolicitacaoNps,
  clicouNaoAvaliarNps,
  visualizouFormularioNps,
  enviouRespostaNps,
  // CERTIFICADO DIGITAL
  clicouEmEmitirCertificadoDigital,

  // ONBOARDING
  visualizouEtapasProcessoInicio,
  clicouEnviarDocumentacao,
  visualizouEnviarDocumentacao,
  selecionouRg,
  selecionouCnh,
  clicouTirarFotoCnh,
  clicouSelecionarArquivoCnh,
  clicouModalSelecionarArquivoCnh,
  clicouTirarFotoRg,
  visualizouPaginaDocumentoErro,
  visualizouModalDocumentoErro,
  visualizouDocumentoValidado,
  visualizouEnviarReconhecimentoFacial,
  clicouEnviarReconhecimentoFacial,
  visualizouRevisaoDadosPessoais,
  clicouConfirmarDadosPessoais,
  visualizouRevisaoDadosEmpresa,
  clicouConfirmarDadosEmpresa,
  clicouConfirmarCondicaoEvento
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
