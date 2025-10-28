import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';

import '../../config/config_provider.dart';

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
  excluiuCliente,
  cadastrouCliente,
  visualizouClientes,
  editouCrm,
  editouTelefone,
  visualizouAjuda,
  visualizouPerfil,
  visualizouMinhaConta,
  visualizouDadosBancarios,
  gerouBoleto,
  copiarCodigo,
  visualizouImpostos,
  visualizouDetalheImposto,
  clicouNoLinkDeSuporteTributos,
  solicitouNotaFiscal,
  visualizouNotasFiscais,
  tentouCancelarNotaFiscal,
  tentouSolicitarNotaFiscal,
  visualizouDetalheNotaFiscal,
  cancelouSolicitacaoNotaFiscal,
  visualizouNotasFiscaisListagem,
  editouServico,
  excluiuServico,
  adicionouServico,
  visualizouServicos,
  visualizouDetalheServico,
  visualizouServicosListagem,
  visualizouCalendario,
  duplicouFatura,
  tentouDuplicarFatura,
  visualizouAssinatura,
  iniciouColetaDocumentos,
  finalizouColetaDocumentos,
  visualizouColetaDocumentos,
  acessouFluxoCadastro,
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
  iniciouAgendamentoAssinaturaDigital,
  finalizouAgendamentoAssinaturaDigital,
  clicouEmTooltip,
  visualizouSolicitacaoNps,
  clicouNaoAvaliarNps,
  visualizouFormularioNps,
  enviouRespostaNps,
  clicouEmEmitirCertificadoDigital,
  visualizouEtapasProcessoInicio,
  clicouEnviarDocumentacao,
  visualizouEnviarDocumentacao,
  clicouEnviarReconhecimentoFacial,
  visualizouRevisaoDadosPessoais,
  clicouConfirmarDadosPessoais,
  visualizouRevisaoDadosEmpresa,
  clicouConfirmarDadosEmpresa,
  clicouConfirmarCondicaoEv,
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
    final mixpanel = await Mixpanel.init(
      ConfigProvider.instance.mixpanelToken,
      trackAutomaticEvents: true,
    );

    // Mixpanel: sempre envia eventos (debug e release)
    await mixpanel.track(event.name, properties: parameters);

    // Firebase e identificação: apenas em release
    if (!kDebugMode) {
      if (name != null && email != null) {
        final distinctId = await mixpanel.getDistinctId();
        await mixpanel.identify(id ?? distinctId);

        mixpanel.getPeople().set('name', name);
        mixpanel.getPeople().set('\$email', email);
        mixpanel.getPeople().set('\$company', company);
      }

      await FirebaseAnalytics.instance.logEvent(
        name: event.name,
        parameters: parameters?.map(
          (key, value) => MapEntry(key, value as Object),
        ),
      );
      await FirebaseInAppMessaging.instance.triggerEvent(event.name);
    }
  }
}
