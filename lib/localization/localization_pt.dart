// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class LocalizationPt extends Localization {
  LocalizationPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Caveo';

  @override
  String get taxes => 'Tributos';

  @override
  String get paid => 'Pago';

  @override
  String get value => 'Valor';

  @override
  String get open => 'Em aberto';

  @override
  String get issuer => 'Emissor';

  @override
  String get yesLabel => 'Sim';

  @override
  String get noLabel => 'Não';

  @override
  String get awaitLabel => 'Aguarde';

  @override
  String get alertAttentionTitle => 'Atenção';

  @override
  String get issueInvoiceTitle => 'Emitir Nota Fiscal';

  @override
  String get errorToOpenDocumentLabel => 'Ocorreu um erro.';

  @override
  String get wantToLeaveLabel => 'Tem certeza que deseja sair?';

  @override
  String get documentSizeVerificationLabel =>
      'O documento deve ser menor do que 4MB';

  @override
  String get addDocumentLabel => 'Adicionar Documento';

  @override
  String get addLabel => 'Adicionar';

  @override
  String get deleteFileLabel => 'Quero excluir';

  @override
  String get deleteFileMessage =>
      'Tem certeza que quer excluir isso? Essa ação não poderá ser desfeita.';

  @override
  String get whatTypOfDocumentLabel => 'Qual o tipo de documento?';

  @override
  String get informDocumentName => 'Insira um nome para esse documento';

  @override
  String get totalTaxes => 'Tributos totais';

  @override
  String get partialPayment => 'Pagamento parcial';

  @override
  String get overdue => 'Vencido';

  @override
  String get files => 'Documentos';

  @override
  String get copied => 'Copiado!';

  @override
  String get clientsLabel => 'Clientes';

  @override
  String get activeLabel => 'Ativar';

  @override
  String get closeLabel => 'Fechar';

  @override
  String get quickAccess => 'Acesso rápido';

  @override
  String get login => 'Entrar';

  @override
  String get dueDate => 'Vencimento';

  @override
  String get payment => 'Pagamento';

  @override
  String get waiting => 'Processando';

  @override
  String get updatePaymentStatus => 'Atualizar pagamento';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get pending => 'Pendente';

  @override
  String get cancelInputTitle => 'Cancelar';

  @override
  String get confirmInputTitle => 'Confirmar';

  @override
  String get ticketData => 'Dados da guia';

  @override
  String get issueNewTicket => 'Emitir nova guia';

  @override
  String get youWillReceiveTheNewTicket =>
      'Você receberá a nova guia em até 3 dias úteis, com acréscimo de multa e juros diários';

  @override
  String get copiedBarcode => 'Código de barras copiado.';

  @override
  String get confirmPayments => 'Confirmar pagamentos';

  @override
  String get generateTicket => 'Gerar guia';

  @override
  String get copyBarcode => 'Copiar código de barras';

  @override
  String get requestNewTicket => 'Solicitar nova guia';

  @override
  String get secondTicketSolicited => 'Segunda via solicitada';

  @override
  String get ticketCode => 'Código da guia';

  @override
  String get afterMarkingAPaymentYouCannotUndo =>
      'Após marcar um pagamento, você não pode desfazer essa ação. Confirmar?';

  @override
  String get cadastralStatusTitle => 'Abertura de empresa';

  @override
  String get menuClientsLabel => 'Clientes';

  @override
  String get menuCadastralStatusLabel => 'Abertura de empresa';

  @override
  String get menuSignatureLabel => 'Assinatura';

  @override
  String get menuDocumentCollectionLabel => 'Coleta de documentos';

  @override
  String get menuMyAccountLabel => 'Minha conta';

  @override
  String get menuDataBankLabel => 'Dados Bancários';

  @override
  String get menuMyFilesLabel => 'Meus documentos';

  @override
  String get menuHelpMeLabel => 'Falar com atendimento';

  @override
  String get menuLogoutLabel => 'Encerrar Sessão';

  @override
  String get alertTryAgainLaterTitle => 'Tente novamente em alguns minutos!';

  @override
  String get tributesEmptyTaxesLabel =>
      'Você não tem tributos listados \n para o ano selecionado';

  @override
  String get requestError =>
      'Aconteceu um erro inesperado com os nossos servidores.';

  @override
  String get timeoutError =>
      'O tempo de requisição esgotou, tente novamente mais tarde.';

  @override
  String get mappingFailureError =>
      'Ocorreu um erro na sua solicitação. Verifique sua conexão ou veja se todas as informações estão corretas!';

  @override
  String get multipleAccountsLoggedError =>
      'Parece que esta conta está sendo utilizada em outro dispositivo. Faça login novamente.';

  @override
  String get looksLikeYouHaventRegisteredAnyClientYetMessage =>
      'Lista de clientes vazia';

  @override
  String get report => 'Relatórios';

  @override
  String get emptyList => 'Lista vazia';

  @override
  String get functionalityUnderDevelopment =>
      'Funcionalidade em desenvolvimento!';

  @override
  String get youDontHaveReportYet => 'Você ainda não possui relatórios';

  @override
  String get swipeDown => 'Deslize para baixo';

  @override
  String get invoiceButtonLabel => 'Emitir Nota Fiscal';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get chooseADateLabel => 'Escolha uma data';

  @override
  String get canceledSubscriptionMessage =>
      'Sua assinatura está vencida, renove agora mesmo e tenha acesso completo ao aplicativo!';

  @override
  String get signatureTitle => 'Assinatura';

  @override
  String get companyOpeningProcessTitle => 'Processo de abertura de empresa';

  @override
  String get comeBackLabel => 'Voltar';

  @override
  String get unsuccessfulRequest =>
      'Aconteceu um erro na requisição, tente novamente mais tarde!';

  @override
  String get selectOrSearchClientMessage => 'Selecione ou busque o cliente';

  @override
  String get searchByNameInputHint => 'Pesquise aqui um cliente...';

  @override
  String get defaultSearchInputHint => 'Pesquise aqui...';

  @override
  String get informHereInputHint => 'Insira aqui';

  @override
  String get notBilledLabel => 'Não Faturados';

  @override
  String get legalPersonLabel => 'Pessoa Jurídica';

  @override
  String get naturalPersonLabel => 'Pessoa Física';

  @override
  String get issuedInvoiceLabel => 'Emitida';

  @override
  String get issuedInvoicesLabel => 'Emitidas';

  @override
  String get whatsAppLabel => 'WhatsApp';

  @override
  String get requestedLabel => 'Solicitadas';

  @override
  String get processingLabel => 'Processando';

  @override
  String get processingBillingLabel => 'Processando Faturamento';

  @override
  String get defaultUnderstoodInputTitle => 'Ok, entendi ;)';

  @override
  String get monthClosureTotalPayableLabel => 'Total a pagar';

  @override
  String get monthClosureTotalReceivableLabel => 'Total a receber';

  @override
  String get yearTaxesNoTributesLabel => 'Sem tributos';

  @override
  String get defaultContinueInputTitle => 'Continuar';

  @override
  String get defaultSummaryTitle => 'Resumo';

  @override
  String get defaultDateLabel => 'Data';

  @override
  String get defaultHospitalLabel => 'Hospital';

  @override
  String get defaultObservationsLabel => 'Observações';

  @override
  String get defaultPatientLabel => 'Paciente';

  @override
  String get defaultPriceLabel => 'Valor';

  @override
  String get defaultDatePickerHint => 'Confirme a data';

  @override
  String get defaultIssueInvoice => 'Emitir nota fiscal';

  @override
  String get defaultEmptyLabel => 'Vazio';

  @override
  String get signInEmptyEmailInputError => 'Informe um e-mail';

  @override
  String get signInInvalidEmailInputError => 'E-mail inválido';

  @override
  String get signInEmptyPasswordInputError => 'Informe uma senha';

  @override
  String get signInEnterLabel => 'Entrar';

  @override
  String get signInEmailTitle => 'Email';

  @override
  String get signInPasswordLabel => 'Senha';

  @override
  String get signInPasswordInputHint => 'Digite sua senha';

  @override
  String get signInEmailInputHint => 'exemplo@mail.com';

  @override
  String get signInForgotYourPasswordInputTitle => 'Esqueceu sua senha?';

  @override
  String get nameInputTitle => 'Nome';

  @override
  String get emailInputTitle => 'Email';

  @override
  String get editInputTitle => 'Editar';

  @override
  String get deleteLabel => 'Excluir';

  @override
  String get phoneInputTitle => 'Telefone';

  @override
  String get addressInputTitle => 'Endereço';

  @override
  String get editClientLabel => 'Editar cliente';

  @override
  String get clientDetailsLabel => 'Detalhes do cliente';

  @override
  String get onboardingFirstTitleLabel => 'Controle seus serviços';

  @override
  String get onboardingFirstDescriptionLabel =>
      'Tome nota de todos os seus serviços e clientes. Chega de planilhas externas.';

  @override
  String get onboardingSecondTitleLabel => 'Acompanhe seu faturamento';

  @override
  String get onboardingSecondDescriptionLabel =>
      'Veja os detalhes dos seus pagamentos e faturas mensais.';

  @override
  String get onboardingThirdTitleLabel => 'Bem-vindo ao Caveo';

  @override
  String get onboardingThirdDescriptionLabel =>
      'Agora você pode ter toda sua contabilidade na palma da sua mão.';

  @override
  String get onboardingDescriptionFormStepsTitle =>
      'Esse processo possui algumas etapas, então recomendamos que reserve um tempo para responder com tranquilidade.';

  @override
  String get onboardingLetsGetItStartedTitle => ' Vamos começar? :)';

  @override
  String helloSendDocumentLabel(Object name) {
    return 'Olá, Dr.(a) $name!';
  }

  @override
  String invoiceDateSubtitleLabel(String month, String year) {
    return '$month de $year';
  }

  @override
  String get sendDocumentStarNewFormLabel => 'Iniciar nova abertura';

  @override
  String get sendDocumentContinueFormLabel => 'Continuar de onde parei';

  @override
  String get concludeLabel => 'Concluímos!';

  @override
  String get iGotItEmojiLabel => 'Ok, entendi :)';

  @override
  String get sendDocumentVerificationMessage =>
      'verificamos que você não tem uma empresa em aberto. Mas não se preocupe. Iremos te ajudar nesse processo ;). Clique em \'Iniciar nova abertura\' para começarmos!';

  @override
  String get finishedDocumentMessage =>
      'Você será atualizado de todo o processo de abertura através do app. Entraremos em contato caso necessário, não se preocupe. Desde já, equipe Caveo te dá uma boas-vindas ao app!';

  @override
  String get invoiceDetailsTitle => 'Detalhes da Nota Fiscal';

  @override
  String get invoicesTitle => 'Notas Fiscais';

  @override
  String get invoiceLabel => 'Notas';

  @override
  String get invoiceRecentLabel => 'Nota fiscal mais recente';

  @override
  String invoiceCountTotalLabel(String CountInvoice) {
    return 'Total de notas ($CountInvoice)';
  }

  @override
  String get invoiceInputTitle => 'Emitir nota fiscal';

  @override
  String get invoiceEnableEditingLabel => 'Habilitar edição';

  @override
  String get invoiceBlockEditingLabel => 'Bloquear edição';

  @override
  String get invoiceObservationInputHelper =>
      'Digite as observações sobre sua nota fiscal';

  @override
  String get invoiceEmptyListMessage =>
      'Parece que você ainda não registrou nenhuma nota fiscal. Cadastre alguma nota para começar.';

  @override
  String get cancelRequestInputTitle => 'Cancelar Solicitação';

  @override
  String get dutyLabel => 'Plantão';

  @override
  String get descriptionLabel => 'Descrição';

  @override
  String get clientFlowDefaultObservationFieldLabel =>
      'Campo de observação padrão';

  @override
  String get clientFlowEditObservationFieldLabel => 'Editar observação padrão';

  @override
  String get avenueLabel => 'Receitas';

  @override
  String get expensesLabel => 'Despesas';

  @override
  String get salaryLabel => 'Salário';

  @override
  String get monthlyReportTitle => 'Relatório Mensal';

  @override
  String get monthlyReportHistoryAvenueTitle => 'Histórico de receitas';

  @override
  String get monthlyReportHistoryTaxesTitle => 'Histórico de tributos';

  @override
  String get monthlyReportHistoryExpensesTitle => 'Histórico de despesas';

  @override
  String get monthlyReportTotalLabel => 'Receita do mês';

  @override
  String get monthlyReportTotalReceivedLabel => 'Total recebido';

  @override
  String get monthlyReportProfitLabel => 'Lucro';

  @override
  String get monthlyReportProfitMessage => 'Receita menos as depesas do CNPJ';

  @override
  String get monthlyReportWageLabel => 'Pró-labore';

  @override
  String get monthlyReportWageMessage =>
      'Salário mensal do sócio. Obrigatório para empresas sem funcionários';

  @override
  String get monthlyReportBillIssuedMessage => 'Notas emitidas';

  @override
  String get monthlyReportTaxMessage =>
      'Tributos mais o valor do pró-labore retirado';

  @override
  String get monthlyReportProcessingMessage =>
      'Seu pagamento foi enviado para o órgão público e poderá levar até 7 dias para ser processado.';

  @override
  String get monthTaxesTotalTaxesLabel => 'Tributos totais';

  @override
  String get monthTaxesPaidLabel => 'Pago';

  @override
  String get monthTaxesOpenedLabel => 'Em aberto';

  @override
  String get monthTaxesWaitingLabel => 'Processando';

  @override
  String get monthTaxesUpdateStatusTaxInputHint =>
      'Você não possui tributos com status pendente para realizar essa operação.';

  @override
  String get monthTaxesNoTaxesLabel => 'Sem tributos';

  @override
  String get monthTaxesDoNotHaveSelectedTaxInputHint =>
      'Você não possui tributos listados para o status selecionado.';

  @override
  String get monthTaxesDoNotHaveSelectedTaxMessage => 'Sem tributos';

  @override
  String get monthTaxesPaidTaxesLabel => 'Tributos pagos';

  @override
  String get monthTaxesOpenedTaxesLabel => 'Tributos em aberto';

  @override
  String get monthTaxesWaitingTaxesLabel => 'Tributos em processamento';

  @override
  String get chartFilterPeriodLabel => 'Período';

  @override
  String get chartFilter15DaysLabel => 'Últimos 15 dias';

  @override
  String get chartFilter30DaysLabel => 'Últimos 30 dias';

  @override
  String get chartFilter60DaysLabel => 'Últimos 60 dias';

  @override
  String get chartFilter90DaysLabel => 'Últimos 90 dias';

  @override
  String get chartFilterSpecificPeriodLabel => 'Período específico';

  @override
  String get chartFilterFromLabel => 'De';

  @override
  String get chartFilterToLabel => 'Até';

  @override
  String get chartFilterApplyLabel => 'Aplicar';

  @override
  String get chartFilterCancelLabel => 'Cancelar';

  @override
  String get toAcceptLabel => 'Aceitar';

  @override
  String get termsOfUseMessage => 'Termos de Uso';

  @override
  String get readAndAgreeLabel => 'Li e concordo com ';

  @override
  String get privacyPolicyLabel => 'Políticas de Privacidade';

  @override
  String get contractTermLabel => 'Contrato de Prestação de Serviço';

  @override
  String get documentCollectionTitle => 'Coleta de documentos';

  @override
  String get completeRegistrationMessage => 'Complete seu cadastro';

  @override
  String get termsOfUsePrivacyPolicyTitle =>
      'Termos de uso e política de privacidade';

  @override
  String get acceptedTermsOfUsePrivacyPolicyMessage =>
      'Li e estou de acordo com os ';

  @override
  String get taxPayLetsbankLabel => 'Pagar com LetsBank';

  @override
  String get taxPayNowLabel => 'Pagar agora';

  @override
  String get taxOperationLabel => 'Taxa de operação';

  @override
  String get taxDownloadLabel => 'Download de boleto';

  @override
  String get taxConfirmPaymentLabel => 'Confirmar pagamento';

  @override
  String get taxLetsbankCodeInputTitle => 'Insira o código aqui';

  @override
  String get taxSizeCodeInputHelper => 'Seu código deve possuir 8 caracteres';

  @override
  String get taxCodeExpirationMessage => '*Código expira em ';

  @override
  String get minutesLabel => ' minutos';

  @override
  String get tryAgainLabel => 'Tente novamente';

  @override
  String get paymentErrorTitle => 'Erro no pagamento';

  @override
  String get taxClipboardMessage => '*Copie aqui e pague no seu banco.';

  @override
  String get failureToSendCodeMessage => 'Falha ao enviar código';

  @override
  String get taxVerificationSmsMessage =>
      'Digite o código enviado por SMS para aprovar sua movimentação';

  @override
  String get confirmationSmileLabel => 'Ok ;)';

  @override
  String get textAnimationLoading1Title => 'Verifique seu e-mail';

  @override
  String get textAnimationLoading2Title => 'Estamos verificando...';

  @override
  String get textAnimationLoading3Title => 'Aguarde...';

  @override
  String get textAnimationLoading4Title => 'Pode levar alguns minutos...';

  @override
  String get bankLabel => 'BANCO';

  @override
  String get accountLabel => 'CONTA';

  @override
  String get agencyLabel => 'AG';

  @override
  String get extractsTitle => 'Extratos';

  @override
  String get balanceAvailableTitle => 'Saldo disponível';

  @override
  String get lastTransactionsTitle => 'ÚLTIMAS TRANSAÇÕES';

  @override
  String get noTransactionMessage => 'Você ainda não possui movimentações!';

  @override
  String get andConnective => ' e ';

  @override
  String get informEmailMessage => 'Informe um e-mail';

  @override
  String get areYouSureMessage => 'Você tem certeza?';

  @override
  String get informNameInputError => 'Informe um nome';

  @override
  String get informNumberInputError => 'Informe um número';

  @override
  String get invalidEmailInputError => 'E-mail inválido';

  @override
  String get clientRemovedMessage => 'Cliente removido';

  @override
  String get updatedClientMessage => 'Cliente atualizado';

  @override
  String get businessEmailInputTitle => 'Email do contato comercial';

  @override
  String get businessPhoneInputTitle => 'Telefone do contato comercial';

  @override
  String get informValidNumberInputError => 'Informe um número válido';

  @override
  String get clientToRemoveMessage =>
      'Tem certeza que deseja excluir esse cliente?';

  @override
  String get yourChangesHaveNotBeenSavedMessage =>
      'Suas alterações ainda não foram salvas';

  @override
  String get changeBeLostMessage =>
      'Essa ação removerá permanentemente esse cliente da sua lista.';

  @override
  String get invalidDateWeekMessage =>
      'Selecione uma data menor ou igual a uma semana';

  @override
  String get errorDateWeekTitle => 'Erro no intervalo de data';

  @override
  String get forceUpdateHasUpdatePendingLabel =>
      'Existe uma atualização pendente';

  @override
  String get forceUpdateToUpdateLabel => 'Atualizar';

  @override
  String get forceUpdateContinueUsingTheAppLabel =>
      'Para continuar utilizando o aplicativo é necessário atualizá-lo.';

  @override
  String get stringValidationsInformCepInputError => 'Informe um CEP';

  @override
  String get stringValidationsInformAValidCepInputError =>
      'Informe um CEP válido';

  @override
  String get otherLabel => 'Outros';

  @override
  String get profitLabel => 'Lucro';

  @override
  String get selectLabel => 'Selecione';

  @override
  String get payNowLabel => 'Pagar agora';

  @override
  String get receiveNowLabel => 'Receber agora';

  @override
  String get billsToPayLabel => 'Contas a pagar';

  @override
  String get payAndReceiveLabel => 'Pagar e Receber';

  @override
  String get monthClosureLabel => 'Fechamento do mês';

  @override
  String get billsToReceiveLabel => 'Contas a receber';

  @override
  String get reviewPaymentTitle => 'Revisar pagamentos';

  @override
  String get balanceAvailableLabel => 'Saldo disponível';

  @override
  String get typeDASDescriptionLabel => 'Pagamento da DAS';

  @override
  String get typeDRFDescriptionLabel => 'Pagamento do INSS';

  @override
  String get typeIRPFDescriptionLabel => 'Pagamento do IRPF';

  @override
  String alertTimerErrorMessage(Object minutes) {
    return 'Tente novamente daqui $minutes minutos.';
  }

  @override
  String get extractAccomplishedTitle => 'Realizados';

  @override
  String get paymentUnavailableLabel => 'Ocorreu um erro no pagamento';

  @override
  String get homeViewMonthlyClosureLabel => 'Fechamento do Mês';

  @override
  String get homeViewBankStatementLabel => 'Extrato';

  @override
  String get homeViewServicesLabel => 'Serviços';

  @override
  String get homeViewExtratosLabel => 'Extratos';

  @override
  String get homeViewTaxesLabel => 'Impostos';

  @override
  String get homeViewStartLabel => 'Início';

  @override
  String get homeViewShortcutLabel => 'Atalho';

  @override
  String get homeViewReportLabel => 'Relatório';

  @override
  String defaultHelloLabel(Object username) {
    return 'Olá, $username!';
  }

  @override
  String get homeViewPeriodChartLabel => 'Período';

  @override
  String get homeViewTotalInvoiceChartLabel =>
      'Total de Notas Fiscais emitidas no ano';

  @override
  String get homeViewRenewalLabel => 'Renove sua assinatura';

  @override
  String get homeViewRenewalLateInputTitle => 'Assinar depois';

  @override
  String get homeViewDontIdentifyPaymentLabel =>
      'Não conseguimos identificar seu pagamento. Para assinar novamente clique no botão abaixo.';

  @override
  String get homeViewRenewalConfirmInputTitle => 'Assinar novamente';

  @override
  String get schedulingHomeAwaitingDocumentationLabel =>
      'Enquanto realizamos a análise da documentação enviada, que tal antecipar o agendamento do seu certificado digital?';

  @override
  String get schedulingInfoLabel =>
      'Se tiver alguma dúvida sobre o certificado digital, elaboramos um vídeo explicativo para te ajudar a entender melhor do que se trata.';

  @override
  String get schedulingDoneThanksLabel => 'Obrigado';

  @override
  String get schedulingDoneAwaitingDoctorLabel =>
      'Agora é só aguardar, doutor(a)!\n\nEm breve a certificadora AS Digital entrará em contato por whatsapp para te auxiliar nessa etapa de emissão do seu E-CPF.';

  @override
  String get schedulingDateHasDigitalCertificateLabel =>
      'Você já possui um certificado digital?';

  @override
  String get schedulingDateBirdIdMessageLabel =>
      '*Importante: Certificados do tipo BIRD ID, VIDAAS, certificado digital emitido pelo CRM não funcionam para abertura de empresas';

  @override
  String get schedulingDateSelectDateLabel => 'Selecione a data e período';

  @override
  String get schedulingDateInformDateInputTitle => 'Informe uma data';

  @override
  String get schedulingDateInformPeriodInputTitle => 'Selecione um período';

  @override
  String get schedulingDateMorningLabel => 'Matutino';

  @override
  String get schedulingDateAfternoonLabel => 'Vespertino';

  @override
  String get almostThereTitle => 'Quase lá...';

  @override
  String get thereWasSomeMistakeTitle => 'E-mail não encontrado';

  @override
  String get successPasswordRecoveryError =>
      'Enviamos uma senha temporária para seu e-mail.';

  @override
  String get failurePasswordRecoveryError =>
      'Verifique se o e-mail está correto.';

  @override
  String get uploadFileAwaitLabel => 'Aguarde';

  @override
  String get uploadFileMaxSize => 'Tamanho máx. 4MB';

  @override
  String get uploadFileClickToChange => 'Clique aqui para alterar';

  @override
  String get uploadFileClickToInsert => 'Clique aqui para inserir';

  @override
  String get dropdownItemStateSelectInputHint => 'Informe o estado';

  @override
  String get dropdownItemNotFoundLabel => 'Não encontramos sua pesquisa';

  @override
  String get formNextlabel => 'Próximo';

  @override
  String get formFinishedLabel => 'Finalizar';

  @override
  String get crmLabel => 'CRM';

  @override
  String get emptyLabel => 'Vazio';

  @override
  String get cnpjLabel => 'CNPJ';

  @override
  String get crmInputLabel => 'Novo CRM';

  @override
  String get enterpriseLabel => 'Empresa';

  @override
  String get myAccountTitle => 'Minha conta';

  @override
  String get newPhoneLabel => 'Novo telefone';

  @override
  String get legalDataLabel => 'Dados jurídicos';

  @override
  String get personalDataLabel => 'Dados pessoais';

  @override
  String get crmInputError => 'Campo de CRM vazio!';

  @override
  String get changeMakeTitle => 'Alterações Feitas!';

  @override
  String get phoneInputError => 'Campo de telefone vazio!';

  @override
  String get crmInputErrorMessage => 'Insira um CRM válido';

  @override
  String get dataSaveProfileMessage => 'Dados salvos com sucesso!';

  @override
  String get youForgotSomethingMessage => 'Ops! Você esqueceu algo!';

  @override
  String get crmInputErrorMessageNotValid => 'Insira um crm válido!';

  @override
  String get phoneInputErrorNotValid => 'Insira um telefone válido!';

  @override
  String get triedToGoBackMessage =>
      'Você deve salvar ou cancelar as alterações antes de sair da tela!';

  @override
  String get loginNewAroundHereLabel => 'Novo por aqui? ';

  @override
  String get loginRegisterInputTitle => 'Cadastre-se';

  @override
  String get isThecompanyActiveInputTitle => 'Empresa está ativa?';

  @override
  String get clickForInformationMessage => 'Clique para mais informações';

  @override
  String get dataBankTitle => 'Dados Bancários';

  @override
  String get myFilesTitle => 'Meus documentos';

  @override
  String get companyFilesTitle => 'Documentos da Empresa';

  @override
  String get companyDocumentLabel => 'Empresarial';

  @override
  String get personalDocumentLabel => 'Pessoal';

  @override
  String get helpMeLabel => 'Me Ajuda';

  @override
  String get logoutLabel => 'Encerrar Sessão';

  @override
  String get changeCompletedMessage => 'Alteração concluída';

  @override
  String get documentsHaveNotYetBeenRegisteredMessage =>
      'Os documentos ainda não foram cadastrados';

  @override
  String get documentSessionUnavailableMessage =>
      'Sessão de documentos indisponível';

  @override
  String get disableCompanyLabel =>
      'Ao pausar o faturamento da sua empresa, você indica que nos próximos meses não haverá emissão de faturas. É fundamental manter o faturamento desativado do primeiro ao último dia do mês, garantindo que nenhuma fatura seja emitida, para que na próxima cobrança você pague apenas pelo serviço administrativo.';

  @override
  String get inactiveCompanyLabel => 'Empresa Inativa';

  @override
  String get invoiceDoNotBillingLabel =>
      'Sua empresa atualmente não está faturando, clique em ativar para voltar a faturar com sua empresa.';

  @override
  String get certificatePjTitle => 'Emissão certificado PJ';

  @override
  String get regularizedCompanyTitle => 'Empresa regularizada';

  @override
  String get taxRegimeTitle => 'Enquadramento do regime tributário';

  @override
  String get certificateNfseTitle => 'Liberação para emissão NFS-e';

  @override
  String get municipalRegistrationTitle => 'Obtenção Inscricão Municipal';

  @override
  String get socialContractTitle => 'Emissão cartão CNPJ e Contrato Social';

  @override
  String get digitalCertificateTitle => 'Emissão de certificado digital PF';

  @override
  String get walletStatementLabel => 'Declarações';

  @override
  String get termsOfUseAgreeInputTitle => 'Concordar e continuar';

  @override
  String get termsOfUseSeeDetailsInputTitle => 'Ver detalhes das condições';

  @override
  String get termsOfUseConditionLabel =>
      'Entendi que preciso cumprir as condições acima para contratar o escritório virtual Caveo.';

  @override
  String get walletSendDocumentsPayslipLabel => 'RPA/Holerite';

  @override
  String get walletSendDocumentsPersonalLabel => 'Pessoal';

  @override
  String get walletViewExclusionDocumentLabel =>
      'Este documento não pode ser excluído.';

  @override
  String get serviceListingBuildInvoiceLabel => 'Emitir Nota Fiscal';

  @override
  String get serviceListingServicesListingLabel =>
      'Lista de serviços realizados dentro do período';

  @override
  String get serviceListingContinueInputTitle => 'Continuar';

  @override
  String get serviceListingNotFoundServiceLabel =>
      'Não encontramos serviços realizados com esse cliente';

  @override
  String get serviceListingNotFoundServiceInputHint =>
      'Você pode prosseguir mesmo na ausência de serviços';

  @override
  String get serviceTypeHealthInsuranceInputTitle => 'Convênio';

  @override
  String get serviceTypeParticularInputTitle => 'Particular';

  @override
  String get serviceTypeDutyInputTitle => 'Plantão';

  @override
  String get serviceTypeOthersInputTitle => 'Outros';

  @override
  String get serviceTypeSelectServiceLabel => 'Selecione o tipo de serviço';

  @override
  String get serviceMedicalDutyTypeSelectServiceLabel =>
      'Selecione o tipo de plantão';

  @override
  String get serviceObservationFormTitle => 'Alguma observação?';

  @override
  String get serviceObservationFormHint => 'Insira uma observação';

  @override
  String get servicePriceTitle => 'Qual o valor?';

  @override
  String get servicePriceLabel => 'Insira o valor';

  @override
  String get servicePriceInputHint => 'R\$ 9.999.99';

  @override
  String get serviceMedicalDutyType6HoursInputTitle => '6 Horas';

  @override
  String get serviceMedicalDutyType12HoursInputTitle => '12 Horas';

  @override
  String get serviceMedicalDutyType24HoursInputTitle => '24 Horas';

  @override
  String serviceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serviços',
      one: '$count serviço',
    );
    return '$_temp0';
  }

  @override
  String get serviceTypeLabel => 'Tipo';

  @override
  String get serviceColorLabel => 'Cor';

  @override
  String get serviceStatusLabel => 'Status';

  @override
  String get serviceListRecentLabel => 'Mais recente';

  @override
  String get serviceListLabel => 'Lista de serviços';

  @override
  String get serviceNotListLabel => 'Sem Serviços';

  @override
  String get serviceEditInputTitle => 'Editar serviço';

  @override
  String get serviceDeleteInputTitle => 'Deletar serviço';

  @override
  String totalOfServicesLabel(int count) {
    return 'Total de serviços ($count)';
  }

  @override
  String get serviceRealizedLabel => 'Serviço realizado';

  @override
  String get serviceNotRealizedLabel => 'Serviço não realizado';

  @override
  String get serviceRealizedInputTitle => 'Realizado';

  @override
  String get serviceNotRealizedInputTitle => 'Não Realizado';

  @override
  String get serviceSelectColorLabel => 'Escolha uma cor';

  @override
  String get servicesChangeServiceStatusLabel => 'Alterar status do serviço';

  @override
  String get colorBankOrangeLabel => 'Laranja';

  @override
  String get colorBankRedLabel => 'Vermelho';

  @override
  String get colorBankBlueLabel => 'Azul';

  @override
  String get colorBankGreenLabel => 'Verde';

  @override
  String get colorBankBrownLabel => 'Marrom';

  @override
  String get colorBankPinkLabel => 'Rosa';

  @override
  String get colorBankBlackLabel => 'Preto';

  @override
  String calendarTypeLabel(String serviceType) {
    return 'Cadastrar $serviceType';
  }

  @override
  String get invoiceAmountBuildInvoiceLabel => 'Emitir Nota Fiscal';

  @override
  String get invoiceAmountWhatValueLabel =>
      'Qual o valor que deve constar na nota fiscal?';

  @override
  String get invoiceAmountDigitAmountInputHint => 'Digite aqui o valor';

  @override
  String get invoiceAmountCurrencyInputHint => 'R\$ 9.999,99';

  @override
  String get invoiceAmountContinueInputTitle => 'Continuar';

  @override
  String get invoiceDateBuildInvoiceTitle => 'Emitir Nota Fiscal';

  @override
  String get invoiceDateChooseInvoiceDateLabel =>
      'Quando deseja emitir sua Nota fiscal?';

  @override
  String get invoiceDateInvoiceNowInputTitle => 'Emitir agora';

  @override
  String get invoiceDateChooseDateInputTitle => 'Emitir em outra data';

  @override
  String get invoiceDateContinueInputTitle => 'Continuar';

  @override
  String get invoiceDescriptionBuildInvoiceTitle => 'Emitir Nota Fiscal';

  @override
  String get invoiceDescriptionBuildInvoiceEditTitle => 'Editar Nota Fiscal';

  @override
  String get invoiceDescriptionWhatInvoiceDescriptionLabel =>
      'Qual a descrição que deve constar na sua nota fiscal?';

  @override
  String get invoiceDescriptionInformDescriptionLabel => 'Insira uma descrição';

  @override
  String get invoiceDescriptionWriteHereInputHint => 'Escreva aqui...';

  @override
  String get invoiceDescriptionContinueInputTitle => 'Continuar';

  @override
  String get documentSendOpenCompanyInputTitle => 'Iniciar abertura de empresa';

  @override
  String get documentSendAccountingExchangeInputTitle =>
      'Trocar de contabilidade';

  @override
  String get documentSendOpenCompanyLabel =>
      'Verificamos que você deseja abrir sua empresa e para iniciar esse processo precisamos de algumas informações.';

  @override
  String get documentSendAccountingExchangeLabel =>
      'Verificamos que você deseja trocar de contabilidade e para facilitar esse processo precisamos de algumas informações.';

  @override
  String get selectHospitalClientListLabel => 'Lista de clientes';

  @override
  String get selectHospitalSkipInputTitle => 'Pular';

  @override
  String get selectHospitalChooseClientLabel =>
      'Selecione algum existente ou adicione';

  @override
  String get selectHospitalNotFoundLabel => 'Não encontrado';

  @override
  String get selectHospitalNotFoundInputHint =>
      'Não encontramos o cliente que você queria. Adicione-o caso tenha os dados.';

  @override
  String get selectHospitalRegisterNewClientInputTitle =>
      'Cadastrar novo cliente';

  @override
  String selectHospitaClientsLabel(Object amount) {
    return 'Clientes ($amount)';
  }

  @override
  String get myAccountEditInformationsInputTitle => 'Editar Informações';

  @override
  String get myAccountFederativeUnitInputLabel => 'UF';

  @override
  String get myAccountCrmNumberInputError =>
      'O CRM deve ser \nde 4 a 6 Números';

  @override
  String get myAccountCrmNumberVoidInputError => 'Informe o número \ndo CRM';

  @override
  String get myAccountCrmUfInputError => 'Selecione \no estado';

  @override
  String get continueButtonContinueInputTitle => 'Continuar';

  @override
  String get continueButtonRegisterInputTitle => 'Registrar';

  @override
  String get deleteButtonInputTitle => 'Deletar';

  @override
  String get signInCancelInputTitle => ' CANCELAR';

  @override
  String get signInIGetItInputTitle => ' OK';

  @override
  String get signInRecoveryPasswordLabel => 'Recuperar Senha';

  @override
  String get signInTypeYourEmailLabel => 'Digite seu email';

  @override
  String get signInInvalidEmaiTitleError => 'Email inválido';

  @override
  String get signInTypeEmailInputTitle => 'Digite o email';

  @override
  String get registerPersonPhysicalPersonInputTitle =>
      'Cadastre seu cliente pessoa física';

  @override
  String get registerPersonTypeZipCodeClientInputTitle =>
      'Digite o Cep do cliente';

  @override
  String get registerPersonCompleteInfoAddressInputTitle =>
      'Complete os dados do endereço';

  @override
  String get registerPersonTypeNumberInputTitle => 'Digite o número';

  @override
  String get registerPersonTypeComplementInputTitle =>
      'Digite o complemento (Opcional)';

  @override
  String get registerPersonNameClientInputTitle => 'Qual o nome do cliente?';

  @override
  String get registerPersonEmailClientInputTitle => 'Qual o email do cliente?';

  @override
  String get registerPersonPhoneClientInputTitle =>
      'Qual o telefone do cliente?';

  @override
  String get registerPersonTypeCpfInputHint => 'Digite o CPF';

  @override
  String get registerPersonInvalidCpfInputError => 'CPF inválido';

  @override
  String get registerPersonZipCodeInputHint => 'CEP';

  @override
  String get registerPersonZipCodeInputError => 'Informe um CEP';

  @override
  String get registerPersonAddressInputHint => 'Endereço';

  @override
  String get registerPersonAddressInputError => 'Preencha o campo endereço';

  @override
  String get registerPersonAddressNumberInputHint => 'Número';

  @override
  String get registerPersonAddressNumberInputError =>
      'Preencha o número do endereço';

  @override
  String get registerPersonAddressComplementInputHint => 'Complemento';

  @override
  String get registerPersonClientNameInputHint => 'Nome';

  @override
  String get registerPersonNameClientInputError => 'Preencha o nome do cliente';

  @override
  String get registerPersonEmailInputHint => 'Email';

  @override
  String get registerPersonFillEmailClientInputError =>
      'Preencha o email do cliente';

  @override
  String get registerPersonTypeValidEmailInputError => 'Digite um email válido';

  @override
  String get registerPersonPhoneNumberInputHint => 'Telefone';

  @override
  String get registerPersonFillClientPhoneInputError =>
      'Preencha o telefone do cliente';

  @override
  String get registerPersonTypeValidPhoneInputError =>
      'Digite um telefone válido';

  @override
  String get registerPersonRegisterTitle => 'Cadastro';

  @override
  String get registerPersonAlertLeftRegisterLabel => 'Sair do cadastro';

  @override
  String get registerPersonAlertLeftRegisterWithoutSaveLabel =>
      'Deseja sair sem salvar as informações?';

  @override
  String get registerPersonFinalizeInputTitle => 'Finalizar';

  @override
  String get registerPersonContinueInputTitle => 'Continuar';

  @override
  String get registerPersonClientCreatedMessage =>
      'Cliente criado com sucesso!';

  @override
  String get registerCompanyFillClientPhoneInputError =>
      'Preencha o número de telefone';

  @override
  String get registerCompanyTypeValidEmailInputError =>
      'Digite um email válido';

  @override
  String get registerCompanyFillEmailClientInputError => 'Digite um email';

  @override
  String get registerCompanyAddressInputError => 'Preencha o campo endereço';

  @override
  String get registerCompanyInvalidCnpjInputError => 'Informe um CNPJ válido';

  @override
  String get registerCompanyAddressNumberInputError =>
      'Preencha o número do endereço';

  @override
  String get registerCompanyFinancialContactInputError =>
      'Informe o nome de um contato financeiro';

  @override
  String get invoiceTabAllTitle => 'Todas';

  @override
  String get invoiceTabErrorTitle => 'Erro na emissão';

  @override
  String get invoiceTabCanceledTitle => 'Canceladas';

  @override
  String get emptyInvoiceListLabel => 'Nenhuma nota fiscal encontrada';

  @override
  String get registerCompanyRegisterInputTitle =>
      'Cadastre seu cliente, clínica ou hospital';

  @override
  String get registerCompanyTypeCnpjInputHint => 'Digite o CNPJ';

  @override
  String get registerCompanyConfirmDataTitle => 'Confirme os dados';

  @override
  String get registerCompanyActivityTitle => 'Atividade';

  @override
  String get registerCompanyAddressTitle => 'Endereço';

  @override
  String get invoiceDetailsConfirmBillingLabel => 'Criar Nota Fiscal';

  @override
  String get invoiceDetailsQuestionAboutCancellationLabel =>
      'Se você tiver alguma dúvida sobre o cancelamento de nota fiscal entre em contato com o nosso suporte.';

  @override
  String get alertInvoiceDetailsFailureDownloadDocumentMessage =>
      'Não foi possível baixar documento';

  @override
  String get invoiceDetailsConfirmInputTitle => 'Confirmar';

  @override
  String get invoiceDetailsAttentionLabel => 'Atenção';

  @override
  String get invoiceDetailsCancellationDaysLabel =>
      'Cancelamentos de notas fiscais só podem ser solicitados até o último dia do mês de sua emissão.';

  @override
  String get invoiceDetailsOkInputTitle => 'Ok!';

  @override
  String get invoiceDetailsInvoiceCancelLabel => 'Cancelar Nota Fiscal';

  @override
  String get invoiceDetailsIWantInputTitle => 'Sim, desejo';

  @override
  String get invoiceDetailsIDontWantInputTitle => 'Não quero';

  @override
  String get alertInvoiceDetatilsSuccessBillingMessage =>
      'Nota fiscal criada com sucesso';

  @override
  String get invoiceDetailsFinancialInfoLabel => 'Contato financeiro';

  @override
  String get invoiceDetailsSelectedServicesLabel => 'Serviços selecionados';

  @override
  String get invoiceDetailsInvoiceLabel => 'Detalhes da Nota Fiscal';

  @override
  String get invoiceDetailsHospitalLabel => 'Hospital';

  @override
  String get invoiceDetailsAmountLabel => 'Valor';

  @override
  String get invoiceDetailsIssueDateLabel => 'Data de solicitação';

  @override
  String get invoiceDetailsBillingDateLabel => 'Data de emissão';

  @override
  String get invoiceDetailsDescriptionLabel => 'Descrição';

  @override
  String get invoiceDetailsBillInputTitle => 'Emitir Nota Fiscal';

  @override
  String get invoiceDetailsScheduleInputTitle => 'Agendar Nota Fiscal';

  @override
  String get invoiceDetailsDuplicateInputTitle => 'Duplicar nota fiscal';

  @override
  String get invoiceStatusNotBilledLabel => 'Não emitida';

  @override
  String get invoiceStatusBillingRequestedLabel => 'Emissão solicitada';

  @override
  String get invoiceStatusCancellationRequestedLabel =>
      'Cancelamento solicitado';

  @override
  String get invoiceStatusCanceledLabel => 'Cancelado';

  @override
  String get invoiceResendEmail => 'Email reenviado com sucesso';

  @override
  String get invoiceStatusErrorLabel => 'Erro';

  @override
  String get invoiceStatusWaitingLabel => 'Aguardando Prefeitura';

  @override
  String get invoiceStatusCanceledOperationLabel =>
      'Cancelamento realizado pelo usuário';

  @override
  String get invoiceStatusCancellationOperationLabel =>
      'Cancelamento solicitado pelo usuário';

  @override
  String get defaultPdfLabel => 'PDF';

  @override
  String get defaultXmlLabel => 'XML';

  @override
  String get defaultResendLabel => 'Reenviar';

  @override
  String get defaultCharacterLimitationInputError =>
      'Limite de caracteres excedido';

  @override
  String get serviceDescriptionServiceTitle => 'Serviço';

  @override
  String get serviceDescriptionWichServiceLabel => 'Qual o serviço?';

  @override
  String get serviceDescriptionInformDescriptionLabel => 'Insira uma descrição';

  @override
  String get serviceDescriptionWriteHereInputHint => 'Escreva aqui...';

  @override
  String get serviceDescriptionFavoritesLabel => 'Favoritos:';

  @override
  String get serviceDescriptionContinueInputTitle => 'Continuar';

  @override
  String get serviceDescriptionEmptyLabel => 'Vazio';

  @override
  String get patientServiceTitle => 'Serviço';

  @override
  String get patientWhichPatientLabel => 'Qual o paciente?';

  @override
  String get patientInformNamePatientLabel => 'Insira um nome';

  @override
  String get patientWriteHereInputHint => 'Insira aqui...';

  @override
  String get insuranceServiceTitle => 'Serviço';

  @override
  String get insuranceSelectInsuranceLabel => 'Selecione seu convênio';

  @override
  String get registerCompanyFinancialContactInputTitle =>
      'Qual o nome do contato financeiro?';

  @override
  String get registerCompanyFinancialEmailInputTitle =>
      'Qual o email do contato financeiro?';

  @override
  String get registerCompanyFinancialPhoneTitle =>
      'Qual o telefone do contato financeiro?';

  @override
  String get alertRegisterCompanyAlertClientCreatedLabel =>
      'Cliente criado com sucesso!';

  @override
  String get clientFlowEditDataInputTitle => 'Editar informações';

  @override
  String get clientFlowfantasyNameInputLabel => 'Nome fantasia';

  @override
  String get clientFlowNewNameInputLabel => 'Novo nome';

  @override
  String get clientFlowNewEmailInputTitle => 'Novo email';

  @override
  String get clientFlowDefaultDescriptionFieldInputLabel =>
      'Campo de descrição padrão';

  @override
  String get clientFlowInsertDescriptionInputLabel =>
      'Insira uma descrição (Opcional)';

  @override
  String get clientFlowEditClientInputTitle => 'Editar cliente';

  @override
  String clientFlowTotalCaractersIndicatorLabel(
    Object caracters,
    Object totalCaracters,
  ) {
    return '$caracters/$totalCaracters';
  }

  @override
  String get clientSecondaryEmailLabel => 'Email Alternativo';

  @override
  String get clientAddSecondaryEmailInputTitle =>
      '+ Adicionar um email alternativo';

  @override
  String get clientRemoveSecondaryEmailInputTitle =>
      '- Remover email alternativo';

  @override
  String get allServiceTabLabel => 'Todos';

  @override
  String get connectionStateErrorConnectionLabel =>
      'Houve um problema de conexão.';

  @override
  String get connectionStateVerifyConnectionLabel =>
      'Verifique se seu dispositivo esta conectado à internet.';

  @override
  String get connectionStateTryAgainInputTitle => 'Tentar novamente';

  @override
  String get unbilledServiceTabLabel => 'Não faturado';

  @override
  String get emptyServiceListLabel => 'Nenhum serviço encontrado';

  @override
  String get bankDataTitle => 'Dados Bancários';

  @override
  String get bankDataSelectBankInputTitle => 'Selecione seu Banco';

  @override
  String get bankDataSavedBankDataMessage => 'Dados salvos com sucesso';

  @override
  String get bankDataAgencyNumberInputError => 'Insira o número da agência';

  @override
  String get bankDataAccountNumberInputError => 'Insira o número da conta';

  @override
  String get bankDataAccountExampleInputLabel => 'Ex. 1181-9';

  @override
  String get bankDataUpdateInputTitle => 'Atualizar';

  @override
  String get bankDataRegisterInputTitle => 'Registrar';

  @override
  String get bankDataBankInputError => 'Selecione um banco';

  @override
  String get invoiceStatusCopyInvoiceLabel => 'Copiar Nota Fiscal';

  @override
  String selectBankLabel(Object amount) {
    return 'Lista de bancos ($amount)';
  }

  @override
  String get invoiceAddressLabel => 'Qual o local que prestou o serviço?';

  @override
  String get invoiceAddressServiceLocationLabel =>
      'Caso o local de prestação de serviço seja diferente do local padrão do hospital/paciente, altere para o local correto.';

  @override
  String get invoiceAddressCurrentLocationLabel => 'Local atual';

  @override
  String get invoiceAddressAddNewLocationLabel => 'Adicionar novo local';

  @override
  String get invoiceAddressNextInputTitle => 'Continuar';

  @override
  String get invoiceAddressLocalTitle => 'Emitir Nota Fiscal';

  @override
  String get invoiceAddressSearchTitle => 'Emitir Nota Fiscal';

  @override
  String get invoiceAddressSearchStateSelectionLabel => 'Selecionar estado';

  @override
  String get invoiceAddressSearchCitySelectionLabel => 'Selecione o município';

  @override
  String get invoiceAddressSearchInputTitle => 'Pesquisar';

  @override
  String get invoiceAddressSearchListOfCitiesLabel => 'Lista de municípios';

  @override
  String get invoiceAddressFailedCitiesLabel => 'Falha ao obter cidades';

  @override
  String get invoiceAddressFailedStatesLabel => 'Falha ao obter estados';

  @override
  String get invoiceAddressInformCityInputError => 'Informe uma cidade';

  @override
  String get invoiceAddressInformPlaceInputError => 'Informe um logradouro';

  @override
  String get invoiceAddressInformStateInputError => 'Informe um estado';

  @override
  String get invoiceAddressInformNeighborhoodInputError => 'Informe um bairro';

  @override
  String get addressFormViewDataAddressLabel => 'Dados do endereço';

  @override
  String get addressFormViewNeighborhoodInputHint => 'Bairro';

  @override
  String get addressFormViewCityInputHint => 'Cidade';

  @override
  String get addressFormViewStateInputHint => 'Estado';

  @override
  String get addressFormViewStreetInputHint => 'Logradouro';

  @override
  String get invoiceAddressSearchInformLocalLabel =>
      'Informe o local que prestou o serviço.';

  @override
  String get defaultFinishedInputTitle => 'Finalizar';

  @override
  String get selectBankTitle => 'Selecione o Banco';

  @override
  String get selectBankSearchBankLabel =>
      'Pesquise por um banco na lista abaixo';

  @override
  String get alertInvoiceCompanyTitle =>
      'Para solicitar Notas Fiscais a empresa precisa estar 100% regularizada. Veja o status em seu perfil na opção Abertura de Empresa';

  @override
  String get companyIsNotActiveTitle => 'Esta empresa não está ativa!';

  @override
  String get alertOpsTitle => 'Ops!';

  @override
  String get alertPickDateInputTitle => 'Escolher';

  @override
  String get registrationStepsYouDoNotYetHaveRegistration =>
      'O processo de abertura da sua empresa ainda não foi atualizado';

  @override
  String get registrationStepsChoseAStepLabel => 'Escolha uma etapa';

  @override
  String get registrationStepsToFinishLabel => 'Passos para concluir';

  @override
  String registrationStepsCompletesLabel(Object completed, Object total) {
    return '$completed/$total concluídas';
  }

  @override
  String get registrationStepsCompleteLabel => 'Completo';

  @override
  String get registrationStepsCurrentLabel => 'Atual';

  @override
  String get registrationStepsRemainingLabel => 'Restantes';

  @override
  String get registrationStepsSeeDocumentsWalletInputTitle =>
      'Ver Meus documentos';

  @override
  String get registrationStepsEmitCertificateInputTitle =>
      'Emitir Certificado Digital';

  @override
  String get registrationStepsConcludeInputTitle => 'Concluir';

  @override
  String get alertStepsCertificateEmittedMessage =>
      'Agendamento do certificado';

  @override
  String get alertStepsCertificateEmittedDescription =>
      'Se você já fez o agendamento do seu certificado, não é necessário repetir o processo, pois seu registro já está em nosso sistema.';

  @override
  String get alertStepsDocumentsLinkMessage => 'Vínculo PJ no CRM';

  @override
  String get alertStepsDocumentsLinkDescription =>
      'Olá Dr(a)! Gostaríamos de informar a importância de realizar o vínculo da sua empresa no CRM. Se ainda não realizou, nos chame no suporte que te auxiliamos.';

  @override
  String get alertSelectedCitiesDocumentsLinkDescription =>
      'Se você já tem o seu CRM Pessoa Física, agora pode vincular sua empresa ao CRM. O vínculo é obrigatório por lei, e necessário em maior parte dos locais de trabalho.\n\nSe você ainda não estiver usando sua PJ, podemos fazer isso posteriormente. Entre em contato com nossa equipe!';

  @override
  String get alertIAgreeInputTitle => 'Estou Ciente';

  @override
  String get alertMakeContactInputTitle => 'Entrar em Contato';

  @override
  String get alertFailureLaunchUrlMessage =>
      'Não foi possível abrir o link no momento. Tente novamente mais tarde!';

  @override
  String get npsEvaluateLabel => 'Avaliar';

  @override
  String get npsNpsDescriptionLabel =>
      'Em uma escala de 0 a 10, qual é a chance de você indicar a Caveo para alguém?';

  @override
  String get npsCommentDescriptionLabel =>
      'Deixe um comentário para nós (Opcional)';

  @override
  String get npsCommentInputHint => 'Escreva aqui ...';

  @override
  String get npsCommentInputError => '* Dê uma nota para a Caveo';

  @override
  String get npsSendInputLabel => 'Enviar';

  @override
  String get npsInfoEvaluateInputTitle => 'Avaliar';

  @override
  String get npsInfoEvaluateTitleLabel => 'Está curtindo nosso app?';

  @override
  String get npsInfoDescriptionLabel =>
      'Faça uma avaliação da sua experiência. O seu feedback é muito importante para nós melhorarmos cada vez mais!';

  @override
  String get alertNpsConfirmRefuseTitleLabel => 'Sua opinião é importante!';

  @override
  String get alertNpsConfirmRefuseDescriptionLabel =>
      'Você realmente gostaria de não avaliar?';

  @override
  String get alertNpsRefuseEvaluateInputTitle => 'Não avaliar';

  @override
  String get alertNpsSuccessTitleLabel => 'Feedback enviado com sucesso!';

  @override
  String get homeViewDigitalCertificateMessage =>
      'Ei! Seu certificado digital está quase vencendo. Para evitar qualquer interrupção na emissão de suas notas, clique no botão abaixo e agende a renovação. 😊';

  @override
  String get homeViewDigitalCertificateConfirm => 'Agendar Minha Renovação';

  @override
  String get homeViewDigitalCertificateExpiredMessage =>
      'Seu certificado digital expirou, e a emissão de notas fiscais foi bloqueada. Para resolver isso rapidamente, clique no botão abaixo e faça a renovação agora.';

  @override
  String get homeViewDigitalCertificateExpiredAlertTitle =>
      'Certificado Digital Vencido!';

  @override
  String get overdueTaxesExpiringMessage =>
      'Lembre-se de voltar até dia 20 para realizar o pagamento dos seus impostos';

  @override
  String overdueTaxesExpiredMessage(Object date) {
    return 'Ei! Você esqueceu de pagar seus impostos e eles venceram no dia $date Você pode recalcular e pagar agora!';
  }

  @override
  String get alertFirstInvoiceIssuedTitle =>
      'Parabéns pela sua \nprimeira Nota Fiscal 🎉  ';

  @override
  String alertInvoiceIssuedMessage(
    Object current_month,
    Object total_estimated_tribute,
  ) {
    return 'Até o momento, você tem cerca de $total_estimated_tribute em impostos a serem pagos no próximo mês.\n\nAs guias com os valores totais estarão disponíveis na aba Impostos até o dia 20 de $current_month para você pagar de forma simples e rápida.';
  }

  @override
  String get concurrentFirstInvoiceIssueTitle =>
      'Sua Nota Fiscal foi \nsolicitada! 🎉';

  @override
  String get alertTaxesRecalculatedTitle =>
      'Seus tributos foram recalculados com sucesso!';

  @override
  String get alertTaxesRecalculatedMessage =>
      'Muito bem! Seus impostos foram recalculados e já estão prontos para pagamento novamente.';

  @override
  String get okLabel => 'Ok ;)';

  @override
  String get viewRecalculatedTaxes => 'Ver tributos';

  @override
  String get confirmTaxesRecalculationTitle =>
      'Você tem certeza que deseja recalcular os seus tributos?';

  @override
  String get confirmTaxesRecalculationMessage =>
      'Essa ação não pode ser desfeita e, se você já tiver pago uma dessas guias, uma cobrança em duplicidade poderá ser gerada.';

  @override
  String get confirmTaxesRecalculationButton => 'Sim, recalcular tributos';

  @override
  String get taxesRecalculatedErrorTitle =>
      'Não foi possível recalcular os seus tributos!';

  @override
  String get taxesRecalculatedErrorMessage =>
      'Por favor, entre em contato com o nosso time de atendimento.';

  @override
  String get taxesRecalculatedErrorButton => 'Ir para WhatsApp';

  @override
  String get forbiddenToChangeAddressMessage =>
      'Não é possível alterar o local do serviço no seu município devido às regras da prefeitura. \n\n Se precisar informar um endereço diferente, inclua-o na descrição da Nota Fiscal.';

  @override
  String get expiredTaxesLabel => 'Tributos Vencidos';
}
