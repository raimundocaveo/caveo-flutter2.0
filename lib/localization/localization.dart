import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'localization_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of Localization
/// returned by `Localization.of(context)`.
///
/// Applications need to include `Localization.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: Localization.localizationsDelegates,
///   supportedLocales: Localization.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the Localization.supportedLocales
/// property.
abstract class Localization {
  Localization(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static Localization? of(BuildContext context) {
    return Localizations.of<Localization>(context, Localization);
  }

  static const LocalizationsDelegate<Localization> delegate =
      _LocalizationDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('pt')];

  /// No description provided for @appTitle.
  ///
  /// In pt, this message translates to:
  /// **'Caveo'**
  String get appTitle;

  /// No description provided for @taxes.
  ///
  /// In pt, this message translates to:
  /// **'Tributos'**
  String get taxes;

  /// No description provided for @paid.
  ///
  /// In pt, this message translates to:
  /// **'Pago'**
  String get paid;

  /// No description provided for @value.
  ///
  /// In pt, this message translates to:
  /// **'Valor'**
  String get value;

  /// No description provided for @open.
  ///
  /// In pt, this message translates to:
  /// **'Em aberto'**
  String get open;

  /// No description provided for @issuer.
  ///
  /// In pt, this message translates to:
  /// **'Emissor'**
  String get issuer;

  /// No description provided for @yesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sim'**
  String get yesLabel;

  /// No description provided for @noLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não'**
  String get noLabel;

  /// No description provided for @awaitLabel.
  ///
  /// In pt, this message translates to:
  /// **'Aguarde'**
  String get awaitLabel;

  /// No description provided for @alertAttentionTitle.
  ///
  /// In pt, this message translates to:
  /// **'Atenção'**
  String get alertAttentionTitle;

  /// No description provided for @issueInvoiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get issueInvoiceTitle;

  /// No description provided for @errorToOpenDocumentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro.'**
  String get errorToOpenDocumentLabel;

  /// No description provided for @wantToLeaveLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja sair?'**
  String get wantToLeaveLabel;

  /// No description provided for @documentSizeVerificationLabel.
  ///
  /// In pt, this message translates to:
  /// **'O documento deve ser menor do que 4MB'**
  String get documentSizeVerificationLabel;

  /// No description provided for @addDocumentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar Documento'**
  String get addDocumentLabel;

  /// No description provided for @addLabel.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar'**
  String get addLabel;

  /// No description provided for @deleteFileLabel.
  ///
  /// In pt, this message translates to:
  /// **'Quero excluir'**
  String get deleteFileLabel;

  /// No description provided for @deleteFileMessage.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que quer excluir isso? Essa ação não poderá ser desfeita.'**
  String get deleteFileMessage;

  /// No description provided for @whatTypOfDocumentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Qual o tipo de documento?'**
  String get whatTypOfDocumentLabel;

  /// No description provided for @informDocumentName.
  ///
  /// In pt, this message translates to:
  /// **'Insira um nome para esse documento'**
  String get informDocumentName;

  /// No description provided for @totalTaxes.
  ///
  /// In pt, this message translates to:
  /// **'Tributos totais'**
  String get totalTaxes;

  /// No description provided for @partialPayment.
  ///
  /// In pt, this message translates to:
  /// **'Pagamento parcial'**
  String get partialPayment;

  /// No description provided for @overdue.
  ///
  /// In pt, this message translates to:
  /// **'Vencido'**
  String get overdue;

  /// No description provided for @files.
  ///
  /// In pt, this message translates to:
  /// **'Documentos'**
  String get files;

  /// No description provided for @copied.
  ///
  /// In pt, this message translates to:
  /// **'Copiado!'**
  String get copied;

  /// No description provided for @clientsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Clientes'**
  String get clientsLabel;

  /// No description provided for @activeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ativar'**
  String get activeLabel;

  /// No description provided for @closeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get closeLabel;

  /// No description provided for @quickAccess.
  ///
  /// In pt, this message translates to:
  /// **'Acesso rápido'**
  String get quickAccess;

  /// No description provided for @login.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get login;

  /// No description provided for @dueDate.
  ///
  /// In pt, this message translates to:
  /// **'Vencimento'**
  String get dueDate;

  /// No description provided for @payment.
  ///
  /// In pt, this message translates to:
  /// **'Pagamento'**
  String get payment;

  /// No description provided for @waiting.
  ///
  /// In pt, this message translates to:
  /// **'Processando'**
  String get waiting;

  /// No description provided for @updatePaymentStatus.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar pagamento'**
  String get updatePaymentStatus;

  /// No description provided for @saveChanges.
  ///
  /// In pt, this message translates to:
  /// **'Salvar alterações'**
  String get saveChanges;

  /// No description provided for @pending.
  ///
  /// In pt, this message translates to:
  /// **'Pendente'**
  String get pending;

  /// No description provided for @cancelInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get cancelInputTitle;

  /// No description provided for @confirmInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get confirmInputTitle;

  /// No description provided for @ticketData.
  ///
  /// In pt, this message translates to:
  /// **'Dados da guia'**
  String get ticketData;

  /// No description provided for @issueNewTicket.
  ///
  /// In pt, this message translates to:
  /// **'Emitir nova guia'**
  String get issueNewTicket;

  /// No description provided for @youWillReceiveTheNewTicket.
  ///
  /// In pt, this message translates to:
  /// **'Você receberá a nova guia em até 3 dias úteis, com acréscimo de multa e juros diários'**
  String get youWillReceiveTheNewTicket;

  /// No description provided for @copiedBarcode.
  ///
  /// In pt, this message translates to:
  /// **'Código de barras copiado.'**
  String get copiedBarcode;

  /// No description provided for @confirmPayments.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar pagamentos'**
  String get confirmPayments;

  /// No description provided for @generateTicket.
  ///
  /// In pt, this message translates to:
  /// **'Gerar guia'**
  String get generateTicket;

  /// No description provided for @copyBarcode.
  ///
  /// In pt, this message translates to:
  /// **'Copiar código de barras'**
  String get copyBarcode;

  /// No description provided for @requestNewTicket.
  ///
  /// In pt, this message translates to:
  /// **'Solicitar nova guia'**
  String get requestNewTicket;

  /// No description provided for @secondTicketSolicited.
  ///
  /// In pt, this message translates to:
  /// **'Segunda via solicitada'**
  String get secondTicketSolicited;

  /// No description provided for @ticketCode.
  ///
  /// In pt, this message translates to:
  /// **'Código da guia'**
  String get ticketCode;

  /// No description provided for @afterMarkingAPaymentYouCannotUndo.
  ///
  /// In pt, this message translates to:
  /// **'Após marcar um pagamento, você não pode desfazer essa ação. Confirmar?'**
  String get afterMarkingAPaymentYouCannotUndo;

  /// No description provided for @cadastralStatusTitle.
  ///
  /// In pt, this message translates to:
  /// **'Abertura de empresa'**
  String get cadastralStatusTitle;

  /// No description provided for @menuClientsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Clientes'**
  String get menuClientsLabel;

  /// No description provided for @menuCadastralStatusLabel.
  ///
  /// In pt, this message translates to:
  /// **'Abertura de empresa'**
  String get menuCadastralStatusLabel;

  /// No description provided for @menuSignatureLabel.
  ///
  /// In pt, this message translates to:
  /// **'Assinatura'**
  String get menuSignatureLabel;

  /// No description provided for @menuDocumentCollectionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Coleta de documentos'**
  String get menuDocumentCollectionLabel;

  /// No description provided for @menuMyAccountLabel.
  ///
  /// In pt, this message translates to:
  /// **'Minha conta'**
  String get menuMyAccountLabel;

  /// No description provided for @menuDataBankLabel.
  ///
  /// In pt, this message translates to:
  /// **'Dados Bancários'**
  String get menuDataBankLabel;

  /// No description provided for @menuMyFilesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Meus documentos'**
  String get menuMyFilesLabel;

  /// No description provided for @menuHelpMeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Falar com atendimento'**
  String get menuHelpMeLabel;

  /// No description provided for @menuLogoutLabel.
  ///
  /// In pt, this message translates to:
  /// **'Encerrar Sessão'**
  String get menuLogoutLabel;

  /// No description provided for @alertTryAgainLaterTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tente novamente em alguns minutos!'**
  String get alertTryAgainLaterTitle;

  /// No description provided for @tributesEmptyTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Você não tem tributos listados \n para o ano selecionado'**
  String get tributesEmptyTaxesLabel;

  /// No description provided for @requestError.
  ///
  /// In pt, this message translates to:
  /// **'Aconteceu um erro inesperado com os nossos servidores.'**
  String get requestError;

  /// No description provided for @timeoutError.
  ///
  /// In pt, this message translates to:
  /// **'O tempo de requisição esgotou, tente novamente mais tarde.'**
  String get timeoutError;

  /// No description provided for @mappingFailureError.
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro na sua solicitação. Verifique sua conexão ou veja se todas as informações estão corretas!'**
  String get mappingFailureError;

  /// No description provided for @multipleAccountsLoggedError.
  ///
  /// In pt, this message translates to:
  /// **'Parece que esta conta está sendo utilizada em outro dispositivo. Faça login novamente.'**
  String get multipleAccountsLoggedError;

  /// No description provided for @looksLikeYouHaventRegisteredAnyClientYetMessage.
  ///
  /// In pt, this message translates to:
  /// **'Lista de clientes vazia'**
  String get looksLikeYouHaventRegisteredAnyClientYetMessage;

  /// No description provided for @report.
  ///
  /// In pt, this message translates to:
  /// **'Relatórios'**
  String get report;

  /// No description provided for @emptyList.
  ///
  /// In pt, this message translates to:
  /// **'Lista vazia'**
  String get emptyList;

  /// No description provided for @functionalityUnderDevelopment.
  ///
  /// In pt, this message translates to:
  /// **'Funcionalidade em desenvolvimento!'**
  String get functionalityUnderDevelopment;

  /// No description provided for @youDontHaveReportYet.
  ///
  /// In pt, this message translates to:
  /// **'Você ainda não possui relatórios'**
  String get youDontHaveReportYet;

  /// No description provided for @swipeDown.
  ///
  /// In pt, this message translates to:
  /// **'Deslize para baixo'**
  String get swipeDown;

  /// No description provided for @invoiceButtonLabel.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get invoiceButtonLabel;

  /// No description provided for @continueLabel.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get continueLabel;

  /// No description provided for @chooseADateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma data'**
  String get chooseADateLabel;

  /// No description provided for @canceledSubscriptionMessage.
  ///
  /// In pt, this message translates to:
  /// **'Sua assinatura está vencida, renove agora mesmo e tenha acesso completo ao aplicativo!'**
  String get canceledSubscriptionMessage;

  /// No description provided for @signatureTitle.
  ///
  /// In pt, this message translates to:
  /// **'Assinatura'**
  String get signatureTitle;

  /// No description provided for @companyOpeningProcessTitle.
  ///
  /// In pt, this message translates to:
  /// **'Processo de abertura de empresa'**
  String get companyOpeningProcessTitle;

  /// No description provided for @comeBackLabel.
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get comeBackLabel;

  /// No description provided for @unsuccessfulRequest.
  ///
  /// In pt, this message translates to:
  /// **'Aconteceu um erro na requisição, tente novamente mais tarde!'**
  String get unsuccessfulRequest;

  /// No description provided for @selectOrSearchClientMessage.
  ///
  /// In pt, this message translates to:
  /// **'Selecione ou busque o cliente'**
  String get selectOrSearchClientMessage;

  /// No description provided for @searchByNameInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Pesquise aqui um cliente...'**
  String get searchByNameInputHint;

  /// No description provided for @defaultSearchInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Pesquise aqui...'**
  String get defaultSearchInputHint;

  /// No description provided for @informHereInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Insira aqui'**
  String get informHereInputHint;

  /// No description provided for @notBilledLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não Faturados'**
  String get notBilledLabel;

  /// No description provided for @legalPersonLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa Jurídica'**
  String get legalPersonLabel;

  /// No description provided for @naturalPersonLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pessoa Física'**
  String get naturalPersonLabel;

  /// No description provided for @issuedInvoiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Emitida'**
  String get issuedInvoiceLabel;

  /// No description provided for @issuedInvoicesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Emitidas'**
  String get issuedInvoicesLabel;

  /// No description provided for @whatsAppLabel.
  ///
  /// In pt, this message translates to:
  /// **'WhatsApp'**
  String get whatsAppLabel;

  /// No description provided for @requestedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Solicitadas'**
  String get requestedLabel;

  /// No description provided for @processingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Processando'**
  String get processingLabel;

  /// No description provided for @processingBillingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Processando Faturamento'**
  String get processingBillingLabel;

  /// No description provided for @defaultUnderstoodInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ok, entendi ;)'**
  String get defaultUnderstoodInputTitle;

  /// No description provided for @monthClosureTotalPayableLabel.
  ///
  /// In pt, this message translates to:
  /// **'Total a pagar'**
  String get monthClosureTotalPayableLabel;

  /// No description provided for @monthClosureTotalReceivableLabel.
  ///
  /// In pt, this message translates to:
  /// **'Total a receber'**
  String get monthClosureTotalReceivableLabel;

  /// No description provided for @yearTaxesNoTributesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sem tributos'**
  String get yearTaxesNoTributesLabel;

  /// No description provided for @defaultContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get defaultContinueInputTitle;

  /// No description provided for @defaultSummaryTitle.
  ///
  /// In pt, this message translates to:
  /// **'Resumo'**
  String get defaultSummaryTitle;

  /// No description provided for @defaultDateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Data'**
  String get defaultDateLabel;

  /// No description provided for @defaultHospitalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Hospital'**
  String get defaultHospitalLabel;

  /// No description provided for @defaultObservationsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Observações'**
  String get defaultObservationsLabel;

  /// No description provided for @defaultPatientLabel.
  ///
  /// In pt, this message translates to:
  /// **'Paciente'**
  String get defaultPatientLabel;

  /// No description provided for @defaultPriceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Valor'**
  String get defaultPriceLabel;

  /// No description provided for @defaultDatePickerHint.
  ///
  /// In pt, this message translates to:
  /// **'Confirme a data'**
  String get defaultDatePickerHint;

  /// No description provided for @defaultIssueInvoice.
  ///
  /// In pt, this message translates to:
  /// **'Emitir nota fiscal'**
  String get defaultIssueInvoice;

  /// No description provided for @defaultEmptyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Vazio'**
  String get defaultEmptyLabel;

  /// No description provided for @signInEmptyEmailInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um e-mail'**
  String get signInEmptyEmailInputError;

  /// No description provided for @signInInvalidEmailInputError.
  ///
  /// In pt, this message translates to:
  /// **'E-mail inválido'**
  String get signInInvalidEmailInputError;

  /// No description provided for @signInEmptyPasswordInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe uma senha'**
  String get signInEmptyPasswordInputError;

  /// No description provided for @signInEnterLabel.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get signInEnterLabel;

  /// No description provided for @signInEmailTitle.
  ///
  /// In pt, this message translates to:
  /// **'Email'**
  String get signInEmailTitle;

  /// No description provided for @signInPasswordLabel.
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get signInPasswordLabel;

  /// No description provided for @signInPasswordInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite sua senha'**
  String get signInPasswordInputHint;

  /// No description provided for @signInEmailInputHint.
  ///
  /// In pt, this message translates to:
  /// **'exemplo@mail.com'**
  String get signInEmailInputHint;

  /// No description provided for @signInForgotYourPasswordInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Esqueceu sua senha?'**
  String get signInForgotYourPasswordInputTitle;

  /// No description provided for @nameInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get nameInputTitle;

  /// No description provided for @emailInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Email'**
  String get emailInputTitle;

  /// No description provided for @editInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get editInputTitle;

  /// No description provided for @deleteLabel.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get deleteLabel;

  /// No description provided for @phoneInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Telefone'**
  String get phoneInputTitle;

  /// No description provided for @addressInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Endereço'**
  String get addressInputTitle;

  /// No description provided for @editClientLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar cliente'**
  String get editClientLabel;

  /// No description provided for @clientDetailsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do cliente'**
  String get clientDetailsLabel;

  /// No description provided for @onboardingFirstTitleLabel.
  ///
  /// In pt, this message translates to:
  /// **'Controle seus serviços'**
  String get onboardingFirstTitleLabel;

  /// No description provided for @onboardingFirstDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tome nota de todos os seus serviços e clientes. Chega de planilhas externas.'**
  String get onboardingFirstDescriptionLabel;

  /// No description provided for @onboardingSecondTitleLabel.
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe seu faturamento'**
  String get onboardingSecondTitleLabel;

  /// No description provided for @onboardingSecondDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Veja os detalhes dos seus pagamentos e faturas mensais.'**
  String get onboardingSecondDescriptionLabel;

  /// No description provided for @onboardingThirdTitleLabel.
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo ao Caveo'**
  String get onboardingThirdTitleLabel;

  /// No description provided for @onboardingThirdDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Agora você pode ter toda sua contabilidade na palma da sua mão.'**
  String get onboardingThirdDescriptionLabel;

  /// No description provided for @onboardingDescriptionFormStepsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Esse processo possui algumas etapas, então recomendamos que reserve um tempo para responder com tranquilidade.'**
  String get onboardingDescriptionFormStepsTitle;

  /// No description provided for @onboardingLetsGetItStartedTitle.
  ///
  /// In pt, this message translates to:
  /// **' Vamos começar? :)'**
  String get onboardingLetsGetItStartedTitle;

  /// No description provided for @helloSendDocumentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Olá, Dr.(a) {name}!'**
  String helloSendDocumentLabel(Object name);

  /// No description provided for @invoiceDateSubtitleLabel.
  ///
  /// In pt, this message translates to:
  /// **'{month} de {year}'**
  String invoiceDateSubtitleLabel(String month, String year);

  /// No description provided for @sendDocumentStarNewFormLabel.
  ///
  /// In pt, this message translates to:
  /// **'Iniciar nova abertura'**
  String get sendDocumentStarNewFormLabel;

  /// No description provided for @sendDocumentContinueFormLabel.
  ///
  /// In pt, this message translates to:
  /// **'Continuar de onde parei'**
  String get sendDocumentContinueFormLabel;

  /// No description provided for @concludeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Concluímos!'**
  String get concludeLabel;

  /// No description provided for @iGotItEmojiLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ok, entendi :)'**
  String get iGotItEmojiLabel;

  /// No description provided for @sendDocumentVerificationMessage.
  ///
  /// In pt, this message translates to:
  /// **'verificamos que você não tem uma empresa em aberto. Mas não se preocupe. Iremos te ajudar nesse processo ;). Clique em \'Iniciar nova abertura\' para começarmos!'**
  String get sendDocumentVerificationMessage;

  /// No description provided for @finishedDocumentMessage.
  ///
  /// In pt, this message translates to:
  /// **'Você será atualizado de todo o processo de abertura através do app. Entraremos em contato caso necessário, não se preocupe. Desde já, equipe Caveo te dá uma boas-vindas ao app!'**
  String get finishedDocumentMessage;

  /// No description provided for @invoiceDetailsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes da Nota Fiscal'**
  String get invoiceDetailsTitle;

  /// No description provided for @invoicesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Notas Fiscais'**
  String get invoicesTitle;

  /// No description provided for @invoiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Notas'**
  String get invoiceLabel;

  /// No description provided for @invoiceRecentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nota fiscal mais recente'**
  String get invoiceRecentLabel;

  /// No description provided for @invoiceCountTotalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Total de notas ({CountInvoice})'**
  String invoiceCountTotalLabel(String CountInvoice);

  /// No description provided for @invoiceInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir nota fiscal'**
  String get invoiceInputTitle;

  /// No description provided for @invoiceEnableEditingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Habilitar edição'**
  String get invoiceEnableEditingLabel;

  /// No description provided for @invoiceBlockEditingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Bloquear edição'**
  String get invoiceBlockEditingLabel;

  /// No description provided for @invoiceObservationInputHelper.
  ///
  /// In pt, this message translates to:
  /// **'Digite as observações sobre sua nota fiscal'**
  String get invoiceObservationInputHelper;

  /// No description provided for @invoiceEmptyListMessage.
  ///
  /// In pt, this message translates to:
  /// **'Parece que você ainda não registrou nenhuma nota fiscal. Cadastre alguma nota para começar.'**
  String get invoiceEmptyListMessage;

  /// No description provided for @cancelRequestInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar Solicitação'**
  String get cancelRequestInputTitle;

  /// No description provided for @dutyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Plantão'**
  String get dutyLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Descrição'**
  String get descriptionLabel;

  /// No description provided for @clientFlowDefaultObservationFieldLabel.
  ///
  /// In pt, this message translates to:
  /// **'Campo de observação padrão'**
  String get clientFlowDefaultObservationFieldLabel;

  /// No description provided for @clientFlowEditObservationFieldLabel.
  ///
  /// In pt, this message translates to:
  /// **'Editar observação padrão'**
  String get clientFlowEditObservationFieldLabel;

  /// No description provided for @avenueLabel.
  ///
  /// In pt, this message translates to:
  /// **'Receitas'**
  String get avenueLabel;

  /// No description provided for @expensesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Despesas'**
  String get expensesLabel;

  /// No description provided for @salaryLabel.
  ///
  /// In pt, this message translates to:
  /// **'Salário'**
  String get salaryLabel;

  /// No description provided for @monthlyReportTitle.
  ///
  /// In pt, this message translates to:
  /// **'Relatório Mensal'**
  String get monthlyReportTitle;

  /// No description provided for @monthlyReportHistoryAvenueTitle.
  ///
  /// In pt, this message translates to:
  /// **'Histórico de receitas'**
  String get monthlyReportHistoryAvenueTitle;

  /// No description provided for @monthlyReportHistoryTaxesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Histórico de tributos'**
  String get monthlyReportHistoryTaxesTitle;

  /// No description provided for @monthlyReportHistoryExpensesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Histórico de despesas'**
  String get monthlyReportHistoryExpensesTitle;

  /// No description provided for @monthlyReportTotalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Receita do mês'**
  String get monthlyReportTotalLabel;

  /// No description provided for @monthlyReportTotalReceivedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Total recebido'**
  String get monthlyReportTotalReceivedLabel;

  /// No description provided for @monthlyReportProfitLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lucro'**
  String get monthlyReportProfitLabel;

  /// No description provided for @monthlyReportProfitMessage.
  ///
  /// In pt, this message translates to:
  /// **'Receita menos as depesas do CNPJ'**
  String get monthlyReportProfitMessage;

  /// No description provided for @monthlyReportWageLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pró-labore'**
  String get monthlyReportWageLabel;

  /// No description provided for @monthlyReportWageMessage.
  ///
  /// In pt, this message translates to:
  /// **'Salário mensal do sócio. Obrigatório para empresas sem funcionários'**
  String get monthlyReportWageMessage;

  /// No description provided for @monthlyReportBillIssuedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Notas emitidas'**
  String get monthlyReportBillIssuedMessage;

  /// No description provided for @monthlyReportTaxMessage.
  ///
  /// In pt, this message translates to:
  /// **'Tributos mais o valor do pró-labore retirado'**
  String get monthlyReportTaxMessage;

  /// No description provided for @monthlyReportProcessingMessage.
  ///
  /// In pt, this message translates to:
  /// **'Seu pagamento foi enviado para o órgão público e poderá levar até 7 dias para ser processado.'**
  String get monthlyReportProcessingMessage;

  /// No description provided for @monthTaxesTotalTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tributos totais'**
  String get monthTaxesTotalTaxesLabel;

  /// No description provided for @monthTaxesPaidLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pago'**
  String get monthTaxesPaidLabel;

  /// No description provided for @monthTaxesOpenedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Em aberto'**
  String get monthTaxesOpenedLabel;

  /// No description provided for @monthTaxesWaitingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Processando'**
  String get monthTaxesWaitingLabel;

  /// No description provided for @monthTaxesUpdateStatusTaxInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Você não possui tributos com status pendente para realizar essa operação.'**
  String get monthTaxesUpdateStatusTaxInputHint;

  /// No description provided for @monthTaxesNoTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sem tributos'**
  String get monthTaxesNoTaxesLabel;

  /// No description provided for @monthTaxesDoNotHaveSelectedTaxInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Você não possui tributos listados para o status selecionado.'**
  String get monthTaxesDoNotHaveSelectedTaxInputHint;

  /// No description provided for @monthTaxesDoNotHaveSelectedTaxMessage.
  ///
  /// In pt, this message translates to:
  /// **'Sem tributos'**
  String get monthTaxesDoNotHaveSelectedTaxMessage;

  /// No description provided for @monthTaxesPaidTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tributos pagos'**
  String get monthTaxesPaidTaxesLabel;

  /// No description provided for @monthTaxesOpenedTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tributos em aberto'**
  String get monthTaxesOpenedTaxesLabel;

  /// No description provided for @monthTaxesWaitingTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tributos em processamento'**
  String get monthTaxesWaitingTaxesLabel;

  /// No description provided for @chartFilterPeriodLabel.
  ///
  /// In pt, this message translates to:
  /// **'Período'**
  String get chartFilterPeriodLabel;

  /// No description provided for @chartFilter15DaysLabel.
  ///
  /// In pt, this message translates to:
  /// **'Últimos 15 dias'**
  String get chartFilter15DaysLabel;

  /// No description provided for @chartFilter30DaysLabel.
  ///
  /// In pt, this message translates to:
  /// **'Últimos 30 dias'**
  String get chartFilter30DaysLabel;

  /// No description provided for @chartFilter60DaysLabel.
  ///
  /// In pt, this message translates to:
  /// **'Últimos 60 dias'**
  String get chartFilter60DaysLabel;

  /// No description provided for @chartFilter90DaysLabel.
  ///
  /// In pt, this message translates to:
  /// **'Últimos 90 dias'**
  String get chartFilter90DaysLabel;

  /// No description provided for @chartFilterSpecificPeriodLabel.
  ///
  /// In pt, this message translates to:
  /// **'Período específico'**
  String get chartFilterSpecificPeriodLabel;

  /// No description provided for @chartFilterFromLabel.
  ///
  /// In pt, this message translates to:
  /// **'De'**
  String get chartFilterFromLabel;

  /// No description provided for @chartFilterToLabel.
  ///
  /// In pt, this message translates to:
  /// **'Até'**
  String get chartFilterToLabel;

  /// No description provided for @chartFilterApplyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Aplicar'**
  String get chartFilterApplyLabel;

  /// No description provided for @chartFilterCancelLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get chartFilterCancelLabel;

  /// No description provided for @toAcceptLabel.
  ///
  /// In pt, this message translates to:
  /// **'Aceitar'**
  String get toAcceptLabel;

  /// No description provided for @termsOfUseMessage.
  ///
  /// In pt, this message translates to:
  /// **'Termos de Uso'**
  String get termsOfUseMessage;

  /// No description provided for @readAndAgreeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Li e concordo com '**
  String get readAndAgreeLabel;

  /// No description provided for @privacyPolicyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Políticas de Privacidade'**
  String get privacyPolicyLabel;

  /// No description provided for @contractTermLabel.
  ///
  /// In pt, this message translates to:
  /// **'Contrato de Prestação de Serviço'**
  String get contractTermLabel;

  /// No description provided for @documentCollectionTitle.
  ///
  /// In pt, this message translates to:
  /// **'Coleta de documentos'**
  String get documentCollectionTitle;

  /// No description provided for @completeRegistrationMessage.
  ///
  /// In pt, this message translates to:
  /// **'Complete seu cadastro'**
  String get completeRegistrationMessage;

  /// No description provided for @termsOfUsePrivacyPolicyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Termos de uso e política de privacidade'**
  String get termsOfUsePrivacyPolicyTitle;

  /// No description provided for @acceptedTermsOfUsePrivacyPolicyMessage.
  ///
  /// In pt, this message translates to:
  /// **'Li e estou de acordo com os '**
  String get acceptedTermsOfUsePrivacyPolicyMessage;

  /// No description provided for @taxPayLetsbankLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pagar com LetsBank'**
  String get taxPayLetsbankLabel;

  /// No description provided for @taxPayNowLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pagar agora'**
  String get taxPayNowLabel;

  /// No description provided for @taxOperationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Taxa de operação'**
  String get taxOperationLabel;

  /// No description provided for @taxDownloadLabel.
  ///
  /// In pt, this message translates to:
  /// **'Download de boleto'**
  String get taxDownloadLabel;

  /// No description provided for @taxConfirmPaymentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar pagamento'**
  String get taxConfirmPaymentLabel;

  /// No description provided for @taxLetsbankCodeInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Insira o código aqui'**
  String get taxLetsbankCodeInputTitle;

  /// No description provided for @taxSizeCodeInputHelper.
  ///
  /// In pt, this message translates to:
  /// **'Seu código deve possuir 8 caracteres'**
  String get taxSizeCodeInputHelper;

  /// No description provided for @taxCodeExpirationMessage.
  ///
  /// In pt, this message translates to:
  /// **'*Código expira em '**
  String get taxCodeExpirationMessage;

  /// No description provided for @minutesLabel.
  ///
  /// In pt, this message translates to:
  /// **' minutos'**
  String get minutesLabel;

  /// No description provided for @tryAgainLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tente novamente'**
  String get tryAgainLabel;

  /// No description provided for @paymentErrorTitle.
  ///
  /// In pt, this message translates to:
  /// **'Erro no pagamento'**
  String get paymentErrorTitle;

  /// No description provided for @taxClipboardMessage.
  ///
  /// In pt, this message translates to:
  /// **'*Copie aqui e pague no seu banco.'**
  String get taxClipboardMessage;

  /// No description provided for @failureToSendCodeMessage.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao enviar código'**
  String get failureToSendCodeMessage;

  /// No description provided for @taxVerificationSmsMessage.
  ///
  /// In pt, this message translates to:
  /// **'Digite o código enviado por SMS para aprovar sua movimentação'**
  String get taxVerificationSmsMessage;

  /// No description provided for @confirmationSmileLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ok ;)'**
  String get confirmationSmileLabel;

  /// No description provided for @textAnimationLoading1Title.
  ///
  /// In pt, this message translates to:
  /// **'Verifique seu e-mail'**
  String get textAnimationLoading1Title;

  /// No description provided for @textAnimationLoading2Title.
  ///
  /// In pt, this message translates to:
  /// **'Estamos verificando...'**
  String get textAnimationLoading2Title;

  /// No description provided for @textAnimationLoading3Title.
  ///
  /// In pt, this message translates to:
  /// **'Aguarde...'**
  String get textAnimationLoading3Title;

  /// No description provided for @textAnimationLoading4Title.
  ///
  /// In pt, this message translates to:
  /// **'Pode levar alguns minutos...'**
  String get textAnimationLoading4Title;

  /// No description provided for @bankLabel.
  ///
  /// In pt, this message translates to:
  /// **'BANCO'**
  String get bankLabel;

  /// No description provided for @accountLabel.
  ///
  /// In pt, this message translates to:
  /// **'CONTA'**
  String get accountLabel;

  /// No description provided for @agencyLabel.
  ///
  /// In pt, this message translates to:
  /// **'AG'**
  String get agencyLabel;

  /// No description provided for @extractsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Extratos'**
  String get extractsTitle;

  /// No description provided for @balanceAvailableTitle.
  ///
  /// In pt, this message translates to:
  /// **'Saldo disponível'**
  String get balanceAvailableTitle;

  /// No description provided for @lastTransactionsTitle.
  ///
  /// In pt, this message translates to:
  /// **'ÚLTIMAS TRANSAÇÕES'**
  String get lastTransactionsTitle;

  /// No description provided for @noTransactionMessage.
  ///
  /// In pt, this message translates to:
  /// **'Você ainda não possui movimentações!'**
  String get noTransactionMessage;

  /// No description provided for @andConnective.
  ///
  /// In pt, this message translates to:
  /// **' e '**
  String get andConnective;

  /// No description provided for @informEmailMessage.
  ///
  /// In pt, this message translates to:
  /// **'Informe um e-mail'**
  String get informEmailMessage;

  /// No description provided for @areYouSureMessage.
  ///
  /// In pt, this message translates to:
  /// **'Você tem certeza?'**
  String get areYouSureMessage;

  /// No description provided for @informNameInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um nome'**
  String get informNameInputError;

  /// No description provided for @informNumberInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um número'**
  String get informNumberInputError;

  /// No description provided for @invalidEmailInputError.
  ///
  /// In pt, this message translates to:
  /// **'E-mail inválido'**
  String get invalidEmailInputError;

  /// No description provided for @clientRemovedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Cliente removido'**
  String get clientRemovedMessage;

  /// No description provided for @updatedClientMessage.
  ///
  /// In pt, this message translates to:
  /// **'Cliente atualizado'**
  String get updatedClientMessage;

  /// No description provided for @businessEmailInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Email do contato comercial'**
  String get businessEmailInputTitle;

  /// No description provided for @businessPhoneInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Telefone do contato comercial'**
  String get businessPhoneInputTitle;

  /// No description provided for @informValidNumberInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um número válido'**
  String get informValidNumberInputError;

  /// No description provided for @clientToRemoveMessage.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja excluir esse cliente?'**
  String get clientToRemoveMessage;

  /// No description provided for @yourChangesHaveNotBeenSavedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Suas alterações ainda não foram salvas'**
  String get yourChangesHaveNotBeenSavedMessage;

  /// No description provided for @changeBeLostMessage.
  ///
  /// In pt, this message translates to:
  /// **'Essa ação removerá permanentemente esse cliente da sua lista.'**
  String get changeBeLostMessage;

  /// No description provided for @invalidDateWeekMessage.
  ///
  /// In pt, this message translates to:
  /// **'Selecione uma data menor ou igual a uma semana'**
  String get invalidDateWeekMessage;

  /// No description provided for @errorDateWeekTitle.
  ///
  /// In pt, this message translates to:
  /// **'Erro no intervalo de data'**
  String get errorDateWeekTitle;

  /// No description provided for @forceUpdateHasUpdatePendingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Existe uma atualização pendente'**
  String get forceUpdateHasUpdatePendingLabel;

  /// No description provided for @forceUpdateToUpdateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar'**
  String get forceUpdateToUpdateLabel;

  /// No description provided for @forceUpdateContinueUsingTheAppLabel.
  ///
  /// In pt, this message translates to:
  /// **'Para continuar utilizando o aplicativo é necessário atualizá-lo.'**
  String get forceUpdateContinueUsingTheAppLabel;

  /// No description provided for @stringValidationsInformCepInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um CEP'**
  String get stringValidationsInformCepInputError;

  /// No description provided for @stringValidationsInformAValidCepInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um CEP válido'**
  String get stringValidationsInformAValidCepInputError;

  /// No description provided for @otherLabel.
  ///
  /// In pt, this message translates to:
  /// **'Outros'**
  String get otherLabel;

  /// No description provided for @profitLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lucro'**
  String get profitLabel;

  /// No description provided for @selectLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione'**
  String get selectLabel;

  /// No description provided for @payNowLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pagar agora'**
  String get payNowLabel;

  /// No description provided for @receiveNowLabel.
  ///
  /// In pt, this message translates to:
  /// **'Receber agora'**
  String get receiveNowLabel;

  /// No description provided for @billsToPayLabel.
  ///
  /// In pt, this message translates to:
  /// **'Contas a pagar'**
  String get billsToPayLabel;

  /// No description provided for @payAndReceiveLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pagar e Receber'**
  String get payAndReceiveLabel;

  /// No description provided for @monthClosureLabel.
  ///
  /// In pt, this message translates to:
  /// **'Fechamento do mês'**
  String get monthClosureLabel;

  /// No description provided for @billsToReceiveLabel.
  ///
  /// In pt, this message translates to:
  /// **'Contas a receber'**
  String get billsToReceiveLabel;

  /// No description provided for @reviewPaymentTitle.
  ///
  /// In pt, this message translates to:
  /// **'Revisar pagamentos'**
  String get reviewPaymentTitle;

  /// No description provided for @balanceAvailableLabel.
  ///
  /// In pt, this message translates to:
  /// **'Saldo disponível'**
  String get balanceAvailableLabel;

  /// No description provided for @typeDASDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pagamento da DAS'**
  String get typeDASDescriptionLabel;

  /// No description provided for @typeDRFDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pagamento do INSS'**
  String get typeDRFDescriptionLabel;

  /// No description provided for @typeIRPFDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pagamento do IRPF'**
  String get typeIRPFDescriptionLabel;

  /// No description provided for @alertTimerErrorMessage.
  ///
  /// In pt, this message translates to:
  /// **'Tente novamente daqui {minutes} minutos.'**
  String alertTimerErrorMessage(Object minutes);

  /// No description provided for @extractAccomplishedTitle.
  ///
  /// In pt, this message translates to:
  /// **'Realizados'**
  String get extractAccomplishedTitle;

  /// No description provided for @paymentUnavailableLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro no pagamento'**
  String get paymentUnavailableLabel;

  /// No description provided for @homeViewMonthlyClosureLabel.
  ///
  /// In pt, this message translates to:
  /// **'Fechamento do Mês'**
  String get homeViewMonthlyClosureLabel;

  /// No description provided for @homeViewBankStatementLabel.
  ///
  /// In pt, this message translates to:
  /// **'Extrato'**
  String get homeViewBankStatementLabel;

  /// No description provided for @homeViewServicesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get homeViewServicesLabel;

  /// No description provided for @homeViewExtratosLabel.
  ///
  /// In pt, this message translates to:
  /// **'Extratos'**
  String get homeViewExtratosLabel;

  /// No description provided for @homeViewTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Impostos'**
  String get homeViewTaxesLabel;

  /// No description provided for @homeViewStartLabel.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get homeViewStartLabel;

  /// No description provided for @homeViewShortcutLabel.
  ///
  /// In pt, this message translates to:
  /// **'Atalho'**
  String get homeViewShortcutLabel;

  /// No description provided for @homeViewReportLabel.
  ///
  /// In pt, this message translates to:
  /// **'Relatório'**
  String get homeViewReportLabel;

  /// No description provided for @defaultHelloLabel.
  ///
  /// In pt, this message translates to:
  /// **'Olá, {username}!'**
  String defaultHelloLabel(Object username);

  /// No description provided for @homeViewPeriodChartLabel.
  ///
  /// In pt, this message translates to:
  /// **'Período'**
  String get homeViewPeriodChartLabel;

  /// No description provided for @homeViewTotalInvoiceChartLabel.
  ///
  /// In pt, this message translates to:
  /// **'Total de Notas Fiscais emitidas no ano'**
  String get homeViewTotalInvoiceChartLabel;

  /// No description provided for @homeViewRenewalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Renove sua assinatura'**
  String get homeViewRenewalLabel;

  /// No description provided for @homeViewRenewalLateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Assinar depois'**
  String get homeViewRenewalLateInputTitle;

  /// No description provided for @homeViewDontIdentifyPaymentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não conseguimos identificar seu pagamento. Para assinar novamente clique no botão abaixo.'**
  String get homeViewDontIdentifyPaymentLabel;

  /// No description provided for @homeViewRenewalConfirmInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Assinar novamente'**
  String get homeViewRenewalConfirmInputTitle;

  /// No description provided for @schedulingHomeAwaitingDocumentationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Enquanto realizamos a análise da documentação enviada, que tal antecipar o agendamento do seu certificado digital?'**
  String get schedulingHomeAwaitingDocumentationLabel;

  /// No description provided for @schedulingInfoLabel.
  ///
  /// In pt, this message translates to:
  /// **'Se tiver alguma dúvida sobre o certificado digital, elaboramos um vídeo explicativo para te ajudar a entender melhor do que se trata.'**
  String get schedulingInfoLabel;

  /// No description provided for @schedulingDoneThanksLabel.
  ///
  /// In pt, this message translates to:
  /// **'Obrigado'**
  String get schedulingDoneThanksLabel;

  /// No description provided for @schedulingDoneAwaitingDoctorLabel.
  ///
  /// In pt, this message translates to:
  /// **'Agora é só aguardar, doutor(a)!\n\nEm breve a certificadora AS Digital entrará em contato por whatsapp para te auxiliar nessa etapa de emissão do seu E-CPF.'**
  String get schedulingDoneAwaitingDoctorLabel;

  /// No description provided for @schedulingDateHasDigitalCertificateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Você já possui um certificado digital?'**
  String get schedulingDateHasDigitalCertificateLabel;

  /// No description provided for @schedulingDateBirdIdMessageLabel.
  ///
  /// In pt, this message translates to:
  /// **'*Importante: Certificados do tipo BIRD ID, VIDAAS, certificado digital emitido pelo CRM não funcionam para abertura de empresas'**
  String get schedulingDateBirdIdMessageLabel;

  /// No description provided for @schedulingDateSelectDateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione a data e período'**
  String get schedulingDateSelectDateLabel;

  /// No description provided for @schedulingDateInformDateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Informe uma data'**
  String get schedulingDateInformDateInputTitle;

  /// No description provided for @schedulingDateInformPeriodInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Selecione um período'**
  String get schedulingDateInformPeriodInputTitle;

  /// No description provided for @schedulingDateMorningLabel.
  ///
  /// In pt, this message translates to:
  /// **'Matutino'**
  String get schedulingDateMorningLabel;

  /// No description provided for @schedulingDateAfternoonLabel.
  ///
  /// In pt, this message translates to:
  /// **'Vespertino'**
  String get schedulingDateAfternoonLabel;

  /// No description provided for @almostThereTitle.
  ///
  /// In pt, this message translates to:
  /// **'Quase lá...'**
  String get almostThereTitle;

  /// No description provided for @thereWasSomeMistakeTitle.
  ///
  /// In pt, this message translates to:
  /// **'E-mail não encontrado'**
  String get thereWasSomeMistakeTitle;

  /// No description provided for @successPasswordRecoveryError.
  ///
  /// In pt, this message translates to:
  /// **'Enviamos uma senha temporária para seu e-mail.'**
  String get successPasswordRecoveryError;

  /// No description provided for @failurePasswordRecoveryError.
  ///
  /// In pt, this message translates to:
  /// **'Verifique se o e-mail está correto.'**
  String get failurePasswordRecoveryError;

  /// No description provided for @uploadFileAwaitLabel.
  ///
  /// In pt, this message translates to:
  /// **'Aguarde'**
  String get uploadFileAwaitLabel;

  /// No description provided for @uploadFileMaxSize.
  ///
  /// In pt, this message translates to:
  /// **'Tamanho máx. 4MB'**
  String get uploadFileMaxSize;

  /// No description provided for @uploadFileClickToChange.
  ///
  /// In pt, this message translates to:
  /// **'Clique aqui para alterar'**
  String get uploadFileClickToChange;

  /// No description provided for @uploadFileClickToInsert.
  ///
  /// In pt, this message translates to:
  /// **'Clique aqui para inserir'**
  String get uploadFileClickToInsert;

  /// No description provided for @dropdownItemStateSelectInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Informe o estado'**
  String get dropdownItemStateSelectInputHint;

  /// No description provided for @dropdownItemNotFoundLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não encontramos sua pesquisa'**
  String get dropdownItemNotFoundLabel;

  /// No description provided for @formNextlabel.
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get formNextlabel;

  /// No description provided for @formFinishedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Finalizar'**
  String get formFinishedLabel;

  /// No description provided for @crmLabel.
  ///
  /// In pt, this message translates to:
  /// **'CRM'**
  String get crmLabel;

  /// No description provided for @emptyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Vazio'**
  String get emptyLabel;

  /// No description provided for @cnpjLabel.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ'**
  String get cnpjLabel;

  /// No description provided for @crmInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'Novo CRM'**
  String get crmInputLabel;

  /// No description provided for @enterpriseLabel.
  ///
  /// In pt, this message translates to:
  /// **'Empresa'**
  String get enterpriseLabel;

  /// No description provided for @myAccountTitle.
  ///
  /// In pt, this message translates to:
  /// **'Minha conta'**
  String get myAccountTitle;

  /// No description provided for @newPhoneLabel.
  ///
  /// In pt, this message translates to:
  /// **'Novo telefone'**
  String get newPhoneLabel;

  /// No description provided for @legalDataLabel.
  ///
  /// In pt, this message translates to:
  /// **'Dados jurídicos'**
  String get legalDataLabel;

  /// No description provided for @personalDataLabel.
  ///
  /// In pt, this message translates to:
  /// **'Dados pessoais'**
  String get personalDataLabel;

  /// No description provided for @crmInputError.
  ///
  /// In pt, this message translates to:
  /// **'Campo de CRM vazio!'**
  String get crmInputError;

  /// No description provided for @changeMakeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Alterações Feitas!'**
  String get changeMakeTitle;

  /// No description provided for @phoneInputError.
  ///
  /// In pt, this message translates to:
  /// **'Campo de telefone vazio!'**
  String get phoneInputError;

  /// No description provided for @crmInputErrorMessage.
  ///
  /// In pt, this message translates to:
  /// **'Insira um CRM válido'**
  String get crmInputErrorMessage;

  /// No description provided for @dataSaveProfileMessage.
  ///
  /// In pt, this message translates to:
  /// **'Dados salvos com sucesso!'**
  String get dataSaveProfileMessage;

  /// No description provided for @youForgotSomethingMessage.
  ///
  /// In pt, this message translates to:
  /// **'Ops! Você esqueceu algo!'**
  String get youForgotSomethingMessage;

  /// No description provided for @crmInputErrorMessageNotValid.
  ///
  /// In pt, this message translates to:
  /// **'Insira um crm válido!'**
  String get crmInputErrorMessageNotValid;

  /// No description provided for @phoneInputErrorNotValid.
  ///
  /// In pt, this message translates to:
  /// **'Insira um telefone válido!'**
  String get phoneInputErrorNotValid;

  /// No description provided for @triedToGoBackMessage.
  ///
  /// In pt, this message translates to:
  /// **'Você deve salvar ou cancelar as alterações antes de sair da tela!'**
  String get triedToGoBackMessage;

  /// No description provided for @loginNewAroundHereLabel.
  ///
  /// In pt, this message translates to:
  /// **'Novo por aqui? '**
  String get loginNewAroundHereLabel;

  /// No description provided for @loginRegisterInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cadastre-se'**
  String get loginRegisterInputTitle;

  /// No description provided for @isThecompanyActiveInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Empresa está ativa?'**
  String get isThecompanyActiveInputTitle;

  /// No description provided for @clickForInformationMessage.
  ///
  /// In pt, this message translates to:
  /// **'Clique para mais informações'**
  String get clickForInformationMessage;

  /// No description provided for @dataBankTitle.
  ///
  /// In pt, this message translates to:
  /// **'Dados Bancários'**
  String get dataBankTitle;

  /// No description provided for @myFilesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Meus documentos'**
  String get myFilesTitle;

  /// No description provided for @companyFilesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Documentos da Empresa'**
  String get companyFilesTitle;

  /// No description provided for @companyDocumentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Empresarial'**
  String get companyDocumentLabel;

  /// No description provided for @personalDocumentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pessoal'**
  String get personalDocumentLabel;

  /// No description provided for @helpMeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Me Ajuda'**
  String get helpMeLabel;

  /// No description provided for @logoutLabel.
  ///
  /// In pt, this message translates to:
  /// **'Encerrar Sessão'**
  String get logoutLabel;

  /// No description provided for @changeCompletedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Alteração concluída'**
  String get changeCompletedMessage;

  /// No description provided for @documentsHaveNotYetBeenRegisteredMessage.
  ///
  /// In pt, this message translates to:
  /// **'Os documentos ainda não foram cadastrados'**
  String get documentsHaveNotYetBeenRegisteredMessage;

  /// No description provided for @documentSessionUnavailableMessage.
  ///
  /// In pt, this message translates to:
  /// **'Sessão de documentos indisponível'**
  String get documentSessionUnavailableMessage;

  /// No description provided for @disableCompanyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ao pausar o faturamento da sua empresa, você indica que nos próximos meses não haverá emissão de faturas. É fundamental manter o faturamento desativado do primeiro ao último dia do mês, garantindo que nenhuma fatura seja emitida, para que na próxima cobrança você pague apenas pelo serviço administrativo.'**
  String get disableCompanyLabel;

  /// No description provided for @inactiveCompanyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Empresa Inativa'**
  String get inactiveCompanyLabel;

  /// No description provided for @invoiceDoNotBillingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sua empresa atualmente não está faturando, clique em ativar para voltar a faturar com sua empresa.'**
  String get invoiceDoNotBillingLabel;

  /// No description provided for @certificatePjTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emissão certificado PJ'**
  String get certificatePjTitle;

  /// No description provided for @regularizedCompanyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Empresa regularizada'**
  String get regularizedCompanyTitle;

  /// No description provided for @taxRegimeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Enquadramento do regime tributário'**
  String get taxRegimeTitle;

  /// No description provided for @certificateNfseTitle.
  ///
  /// In pt, this message translates to:
  /// **'Liberação para emissão NFS-e'**
  String get certificateNfseTitle;

  /// No description provided for @municipalRegistrationTitle.
  ///
  /// In pt, this message translates to:
  /// **'Obtenção Inscricão Municipal'**
  String get municipalRegistrationTitle;

  /// No description provided for @socialContractTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emissão cartão CNPJ e Contrato Social'**
  String get socialContractTitle;

  /// No description provided for @digitalCertificateTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emissão de certificado digital PF'**
  String get digitalCertificateTitle;

  /// No description provided for @walletStatementLabel.
  ///
  /// In pt, this message translates to:
  /// **'Declarações'**
  String get walletStatementLabel;

  /// No description provided for @termsOfUseAgreeInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Concordar e continuar'**
  String get termsOfUseAgreeInputTitle;

  /// No description provided for @termsOfUseSeeDetailsInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes das condições'**
  String get termsOfUseSeeDetailsInputTitle;

  /// No description provided for @termsOfUseConditionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Entendi que preciso cumprir as condições acima para contratar o escritório virtual Caveo.'**
  String get termsOfUseConditionLabel;

  /// No description provided for @walletSendDocumentsPayslipLabel.
  ///
  /// In pt, this message translates to:
  /// **'RPA/Holerite'**
  String get walletSendDocumentsPayslipLabel;

  /// No description provided for @walletSendDocumentsPersonalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pessoal'**
  String get walletSendDocumentsPersonalLabel;

  /// No description provided for @walletViewExclusionDocumentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Este documento não pode ser excluído.'**
  String get walletViewExclusionDocumentLabel;

  /// No description provided for @serviceListingBuildInvoiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get serviceListingBuildInvoiceLabel;

  /// No description provided for @serviceListingServicesListingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lista de serviços realizados dentro do período'**
  String get serviceListingServicesListingLabel;

  /// No description provided for @serviceListingContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get serviceListingContinueInputTitle;

  /// No description provided for @serviceListingNotFoundServiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não encontramos serviços realizados com esse cliente'**
  String get serviceListingNotFoundServiceLabel;

  /// No description provided for @serviceListingNotFoundServiceInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Você pode prosseguir mesmo na ausência de serviços'**
  String get serviceListingNotFoundServiceInputHint;

  /// No description provided for @serviceTypeHealthInsuranceInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Convênio'**
  String get serviceTypeHealthInsuranceInputTitle;

  /// No description provided for @serviceTypeParticularInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Particular'**
  String get serviceTypeParticularInputTitle;

  /// No description provided for @serviceTypeDutyInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Plantão'**
  String get serviceTypeDutyInputTitle;

  /// No description provided for @serviceTypeOthersInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Outros'**
  String get serviceTypeOthersInputTitle;

  /// No description provided for @serviceTypeSelectServiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione o tipo de serviço'**
  String get serviceTypeSelectServiceLabel;

  /// No description provided for @serviceMedicalDutyTypeSelectServiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione o tipo de plantão'**
  String get serviceMedicalDutyTypeSelectServiceLabel;

  /// No description provided for @serviceObservationFormTitle.
  ///
  /// In pt, this message translates to:
  /// **'Alguma observação?'**
  String get serviceObservationFormTitle;

  /// No description provided for @serviceObservationFormHint.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma observação'**
  String get serviceObservationFormHint;

  /// No description provided for @servicePriceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Qual o valor?'**
  String get servicePriceTitle;

  /// No description provided for @servicePriceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Insira o valor'**
  String get servicePriceLabel;

  /// No description provided for @servicePriceInputHint.
  ///
  /// In pt, this message translates to:
  /// **'R\$ 9.999.99'**
  String get servicePriceInputHint;

  /// No description provided for @serviceMedicalDutyType6HoursInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'6 Horas'**
  String get serviceMedicalDutyType6HoursInputTitle;

  /// No description provided for @serviceMedicalDutyType12HoursInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'12 Horas'**
  String get serviceMedicalDutyType12HoursInputTitle;

  /// No description provided for @serviceMedicalDutyType24HoursInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'24 Horas'**
  String get serviceMedicalDutyType24HoursInputTitle;

  /// No description provided for @serviceCountLabel.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{{count} serviço} other{{count} serviços}}'**
  String serviceCountLabel(int count);

  /// No description provided for @serviceTypeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get serviceTypeLabel;

  /// No description provided for @serviceColorLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cor'**
  String get serviceColorLabel;

  /// No description provided for @serviceStatusLabel.
  ///
  /// In pt, this message translates to:
  /// **'Status'**
  String get serviceStatusLabel;

  /// No description provided for @serviceListRecentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Mais recente'**
  String get serviceListRecentLabel;

  /// No description provided for @serviceListLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lista de serviços'**
  String get serviceListLabel;

  /// No description provided for @serviceNotListLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sem Serviços'**
  String get serviceNotListLabel;

  /// No description provided for @serviceEditInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Editar serviço'**
  String get serviceEditInputTitle;

  /// No description provided for @serviceDeleteInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Deletar serviço'**
  String get serviceDeleteInputTitle;

  /// No description provided for @totalOfServicesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Total de serviços ({count})'**
  String totalOfServicesLabel(int count);

  /// No description provided for @serviceRealizedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Serviço realizado'**
  String get serviceRealizedLabel;

  /// No description provided for @serviceNotRealizedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Serviço não realizado'**
  String get serviceNotRealizedLabel;

  /// No description provided for @serviceRealizedInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Realizado'**
  String get serviceRealizedInputTitle;

  /// No description provided for @serviceNotRealizedInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Não Realizado'**
  String get serviceNotRealizedInputTitle;

  /// No description provided for @serviceSelectColorLabel.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma cor'**
  String get serviceSelectColorLabel;

  /// No description provided for @servicesChangeServiceStatusLabel.
  ///
  /// In pt, this message translates to:
  /// **'Alterar status do serviço'**
  String get servicesChangeServiceStatusLabel;

  /// No description provided for @colorBankOrangeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Laranja'**
  String get colorBankOrangeLabel;

  /// No description provided for @colorBankRedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Vermelho'**
  String get colorBankRedLabel;

  /// No description provided for @colorBankBlueLabel.
  ///
  /// In pt, this message translates to:
  /// **'Azul'**
  String get colorBankBlueLabel;

  /// No description provided for @colorBankGreenLabel.
  ///
  /// In pt, this message translates to:
  /// **'Verde'**
  String get colorBankGreenLabel;

  /// No description provided for @colorBankBrownLabel.
  ///
  /// In pt, this message translates to:
  /// **'Marrom'**
  String get colorBankBrownLabel;

  /// No description provided for @colorBankPinkLabel.
  ///
  /// In pt, this message translates to:
  /// **'Rosa'**
  String get colorBankPinkLabel;

  /// No description provided for @colorBankBlackLabel.
  ///
  /// In pt, this message translates to:
  /// **'Preto'**
  String get colorBankBlackLabel;

  /// No description provided for @calendarTypeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar {serviceType}'**
  String calendarTypeLabel(String serviceType);

  /// No description provided for @invoiceAmountBuildInvoiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get invoiceAmountBuildInvoiceLabel;

  /// No description provided for @invoiceAmountWhatValueLabel.
  ///
  /// In pt, this message translates to:
  /// **'Qual o valor que deve constar na nota fiscal?'**
  String get invoiceAmountWhatValueLabel;

  /// No description provided for @invoiceAmountDigitAmountInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite aqui o valor'**
  String get invoiceAmountDigitAmountInputHint;

  /// No description provided for @invoiceAmountCurrencyInputHint.
  ///
  /// In pt, this message translates to:
  /// **'R\$ 9.999,99'**
  String get invoiceAmountCurrencyInputHint;

  /// No description provided for @invoiceAmountContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get invoiceAmountContinueInputTitle;

  /// No description provided for @invoiceDateBuildInvoiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get invoiceDateBuildInvoiceTitle;

  /// No description provided for @invoiceDateChooseInvoiceDateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Quando deseja emitir sua Nota fiscal?'**
  String get invoiceDateChooseInvoiceDateLabel;

  /// No description provided for @invoiceDateInvoiceNowInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir agora'**
  String get invoiceDateInvoiceNowInputTitle;

  /// No description provided for @invoiceDateChooseDateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir em outra data'**
  String get invoiceDateChooseDateInputTitle;

  /// No description provided for @invoiceDateContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get invoiceDateContinueInputTitle;

  /// No description provided for @invoiceDescriptionBuildInvoiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get invoiceDescriptionBuildInvoiceTitle;

  /// No description provided for @invoiceDescriptionBuildInvoiceEditTitle.
  ///
  /// In pt, this message translates to:
  /// **'Editar Nota Fiscal'**
  String get invoiceDescriptionBuildInvoiceEditTitle;

  /// No description provided for @invoiceDescriptionWhatInvoiceDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Qual a descrição que deve constar na sua nota fiscal?'**
  String get invoiceDescriptionWhatInvoiceDescriptionLabel;

  /// No description provided for @invoiceDescriptionInformDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma descrição'**
  String get invoiceDescriptionInformDescriptionLabel;

  /// No description provided for @invoiceDescriptionWriteHereInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Escreva aqui...'**
  String get invoiceDescriptionWriteHereInputHint;

  /// No description provided for @invoiceDescriptionContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get invoiceDescriptionContinueInputTitle;

  /// No description provided for @documentSendOpenCompanyInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Iniciar abertura de empresa'**
  String get documentSendOpenCompanyInputTitle;

  /// No description provided for @documentSendAccountingExchangeInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Trocar de contabilidade'**
  String get documentSendAccountingExchangeInputTitle;

  /// No description provided for @documentSendOpenCompanyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Verificamos que você deseja abrir sua empresa e para iniciar esse processo precisamos de algumas informações.'**
  String get documentSendOpenCompanyLabel;

  /// No description provided for @documentSendAccountingExchangeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Verificamos que você deseja trocar de contabilidade e para facilitar esse processo precisamos de algumas informações.'**
  String get documentSendAccountingExchangeLabel;

  /// No description provided for @selectHospitalClientListLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lista de clientes'**
  String get selectHospitalClientListLabel;

  /// No description provided for @selectHospitalSkipInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Pular'**
  String get selectHospitalSkipInputTitle;

  /// No description provided for @selectHospitalChooseClientLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione algum existente ou adicione'**
  String get selectHospitalChooseClientLabel;

  /// No description provided for @selectHospitalNotFoundLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não encontrado'**
  String get selectHospitalNotFoundLabel;

  /// No description provided for @selectHospitalNotFoundInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Não encontramos o cliente que você queria. Adicione-o caso tenha os dados.'**
  String get selectHospitalNotFoundInputHint;

  /// No description provided for @selectHospitalRegisterNewClientInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar novo cliente'**
  String get selectHospitalRegisterNewClientInputTitle;

  /// No description provided for @selectHospitaClientsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Clientes ({amount})'**
  String selectHospitaClientsLabel(Object amount);

  /// No description provided for @myAccountEditInformationsInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Editar Informações'**
  String get myAccountEditInformationsInputTitle;

  /// No description provided for @myAccountFederativeUnitInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'UF'**
  String get myAccountFederativeUnitInputLabel;

  /// No description provided for @myAccountCrmNumberInputError.
  ///
  /// In pt, this message translates to:
  /// **'O CRM deve ser \nde 4 a 6 Números'**
  String get myAccountCrmNumberInputError;

  /// No description provided for @myAccountCrmNumberVoidInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe o número \ndo CRM'**
  String get myAccountCrmNumberVoidInputError;

  /// No description provided for @myAccountCrmUfInputError.
  ///
  /// In pt, this message translates to:
  /// **'Selecione \no estado'**
  String get myAccountCrmUfInputError;

  /// No description provided for @continueButtonContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get continueButtonContinueInputTitle;

  /// No description provided for @continueButtonRegisterInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Registrar'**
  String get continueButtonRegisterInputTitle;

  /// No description provided for @deleteButtonInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Deletar'**
  String get deleteButtonInputTitle;

  /// No description provided for @signInCancelInputTitle.
  ///
  /// In pt, this message translates to:
  /// **' CANCELAR'**
  String get signInCancelInputTitle;

  /// No description provided for @signInIGetItInputTitle.
  ///
  /// In pt, this message translates to:
  /// **' OK'**
  String get signInIGetItInputTitle;

  /// No description provided for @signInRecoveryPasswordLabel.
  ///
  /// In pt, this message translates to:
  /// **'Recuperar Senha'**
  String get signInRecoveryPasswordLabel;

  /// No description provided for @signInTypeYourEmailLabel.
  ///
  /// In pt, this message translates to:
  /// **'Digite seu email'**
  String get signInTypeYourEmailLabel;

  /// No description provided for @signInInvalidEmaiTitleError.
  ///
  /// In pt, this message translates to:
  /// **'Email inválido'**
  String get signInInvalidEmaiTitleError;

  /// No description provided for @signInTypeEmailInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Digite o email'**
  String get signInTypeEmailInputTitle;

  /// No description provided for @registerPersonPhysicalPersonInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cadastre seu cliente pessoa física'**
  String get registerPersonPhysicalPersonInputTitle;

  /// No description provided for @registerPersonTypeZipCodeClientInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Digite o Cep do cliente'**
  String get registerPersonTypeZipCodeClientInputTitle;

  /// No description provided for @registerPersonCompleteInfoAddressInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Complete os dados do endereço'**
  String get registerPersonCompleteInfoAddressInputTitle;

  /// No description provided for @registerPersonTypeNumberInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Digite o número'**
  String get registerPersonTypeNumberInputTitle;

  /// No description provided for @registerPersonTypeComplementInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Digite o complemento (Opcional)'**
  String get registerPersonTypeComplementInputTitle;

  /// No description provided for @registerPersonNameClientInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Qual o nome do cliente?'**
  String get registerPersonNameClientInputTitle;

  /// No description provided for @registerPersonEmailClientInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Qual o email do cliente?'**
  String get registerPersonEmailClientInputTitle;

  /// No description provided for @registerPersonPhoneClientInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Qual o telefone do cliente?'**
  String get registerPersonPhoneClientInputTitle;

  /// No description provided for @registerPersonTypeCpfInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite o CPF'**
  String get registerPersonTypeCpfInputHint;

  /// No description provided for @registerPersonInvalidCpfInputError.
  ///
  /// In pt, this message translates to:
  /// **'CPF inválido'**
  String get registerPersonInvalidCpfInputError;

  /// No description provided for @registerPersonZipCodeInputHint.
  ///
  /// In pt, this message translates to:
  /// **'CEP'**
  String get registerPersonZipCodeInputHint;

  /// No description provided for @registerPersonZipCodeInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um CEP'**
  String get registerPersonZipCodeInputError;

  /// No description provided for @registerPersonAddressInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Endereço'**
  String get registerPersonAddressInputHint;

  /// No description provided for @registerPersonAddressInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo endereço'**
  String get registerPersonAddressInputError;

  /// No description provided for @registerPersonAddressNumberInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Número'**
  String get registerPersonAddressNumberInputHint;

  /// No description provided for @registerPersonAddressNumberInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o número do endereço'**
  String get registerPersonAddressNumberInputError;

  /// No description provided for @registerPersonAddressComplementInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Complemento'**
  String get registerPersonAddressComplementInputHint;

  /// No description provided for @registerPersonClientNameInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get registerPersonClientNameInputHint;

  /// No description provided for @registerPersonNameClientInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o nome do cliente'**
  String get registerPersonNameClientInputError;

  /// No description provided for @registerPersonEmailInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Email'**
  String get registerPersonEmailInputHint;

  /// No description provided for @registerPersonFillEmailClientInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o email do cliente'**
  String get registerPersonFillEmailClientInputError;

  /// No description provided for @registerPersonTypeValidEmailInputError.
  ///
  /// In pt, this message translates to:
  /// **'Digite um email válido'**
  String get registerPersonTypeValidEmailInputError;

  /// No description provided for @registerPersonPhoneNumberInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Telefone'**
  String get registerPersonPhoneNumberInputHint;

  /// No description provided for @registerPersonFillClientPhoneInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o telefone do cliente'**
  String get registerPersonFillClientPhoneInputError;

  /// No description provided for @registerPersonTypeValidPhoneInputError.
  ///
  /// In pt, this message translates to:
  /// **'Digite um telefone válido'**
  String get registerPersonTypeValidPhoneInputError;

  /// No description provided for @registerPersonRegisterTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cadastro'**
  String get registerPersonRegisterTitle;

  /// No description provided for @registerPersonAlertLeftRegisterLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sair do cadastro'**
  String get registerPersonAlertLeftRegisterLabel;

  /// No description provided for @registerPersonAlertLeftRegisterWithoutSaveLabel.
  ///
  /// In pt, this message translates to:
  /// **'Deseja sair sem salvar as informações?'**
  String get registerPersonAlertLeftRegisterWithoutSaveLabel;

  /// No description provided for @registerPersonFinalizeInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Finalizar'**
  String get registerPersonFinalizeInputTitle;

  /// No description provided for @registerPersonContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get registerPersonContinueInputTitle;

  /// No description provided for @registerPersonClientCreatedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Cliente criado com sucesso!'**
  String get registerPersonClientCreatedMessage;

  /// No description provided for @registerCompanyFillClientPhoneInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o número de telefone'**
  String get registerCompanyFillClientPhoneInputError;

  /// No description provided for @registerCompanyTypeValidEmailInputError.
  ///
  /// In pt, this message translates to:
  /// **'Digite um email válido'**
  String get registerCompanyTypeValidEmailInputError;

  /// No description provided for @registerCompanyFillEmailClientInputError.
  ///
  /// In pt, this message translates to:
  /// **'Digite um email'**
  String get registerCompanyFillEmailClientInputError;

  /// No description provided for @registerCompanyAddressInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo endereço'**
  String get registerCompanyAddressInputError;

  /// No description provided for @registerCompanyInvalidCnpjInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um CNPJ válido'**
  String get registerCompanyInvalidCnpjInputError;

  /// No description provided for @registerCompanyAddressNumberInputError.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o número do endereço'**
  String get registerCompanyAddressNumberInputError;

  /// No description provided for @registerCompanyFinancialContactInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe o nome de um contato financeiro'**
  String get registerCompanyFinancialContactInputError;

  /// No description provided for @invoiceTabAllTitle.
  ///
  /// In pt, this message translates to:
  /// **'Todas'**
  String get invoiceTabAllTitle;

  /// No description provided for @invoiceTabErrorTitle.
  ///
  /// In pt, this message translates to:
  /// **'Erro na emissão'**
  String get invoiceTabErrorTitle;

  /// No description provided for @invoiceTabCanceledTitle.
  ///
  /// In pt, this message translates to:
  /// **'Canceladas'**
  String get invoiceTabCanceledTitle;

  /// No description provided for @emptyInvoiceListLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma nota fiscal encontrada'**
  String get emptyInvoiceListLabel;

  /// No description provided for @registerCompanyRegisterInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cadastre seu cliente, clínica ou hospital'**
  String get registerCompanyRegisterInputTitle;

  /// No description provided for @registerCompanyTypeCnpjInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite o CNPJ'**
  String get registerCompanyTypeCnpjInputHint;

  /// No description provided for @registerCompanyConfirmDataTitle.
  ///
  /// In pt, this message translates to:
  /// **'Confirme os dados'**
  String get registerCompanyConfirmDataTitle;

  /// No description provided for @registerCompanyActivityTitle.
  ///
  /// In pt, this message translates to:
  /// **'Atividade'**
  String get registerCompanyActivityTitle;

  /// No description provided for @registerCompanyAddressTitle.
  ///
  /// In pt, this message translates to:
  /// **'Endereço'**
  String get registerCompanyAddressTitle;

  /// No description provided for @invoiceDetailsConfirmBillingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Criar Nota Fiscal'**
  String get invoiceDetailsConfirmBillingLabel;

  /// No description provided for @invoiceDetailsQuestionAboutCancellationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Se você tiver alguma dúvida sobre o cancelamento de nota fiscal entre em contato com o nosso suporte.'**
  String get invoiceDetailsQuestionAboutCancellationLabel;

  /// No description provided for @alertInvoiceDetailsFailureDownloadDocumentMessage.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível baixar documento'**
  String get alertInvoiceDetailsFailureDownloadDocumentMessage;

  /// No description provided for @invoiceDetailsConfirmInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get invoiceDetailsConfirmInputTitle;

  /// No description provided for @invoiceDetailsAttentionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Atenção'**
  String get invoiceDetailsAttentionLabel;

  /// No description provided for @invoiceDetailsCancellationDaysLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelamentos de notas fiscais só podem ser solicitados até o último dia do mês de sua emissão.'**
  String get invoiceDetailsCancellationDaysLabel;

  /// No description provided for @invoiceDetailsOkInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ok!'**
  String get invoiceDetailsOkInputTitle;

  /// No description provided for @invoiceDetailsInvoiceCancelLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar Nota Fiscal'**
  String get invoiceDetailsInvoiceCancelLabel;

  /// No description provided for @invoiceDetailsIWantInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Sim, desejo'**
  String get invoiceDetailsIWantInputTitle;

  /// No description provided for @invoiceDetailsIDontWantInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Não quero'**
  String get invoiceDetailsIDontWantInputTitle;

  /// No description provided for @alertInvoiceDetatilsSuccessBillingMessage.
  ///
  /// In pt, this message translates to:
  /// **'Nota fiscal criada com sucesso'**
  String get alertInvoiceDetatilsSuccessBillingMessage;

  /// No description provided for @invoiceDetailsFinancialInfoLabel.
  ///
  /// In pt, this message translates to:
  /// **'Contato financeiro'**
  String get invoiceDetailsFinancialInfoLabel;

  /// No description provided for @invoiceDetailsSelectedServicesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Serviços selecionados'**
  String get invoiceDetailsSelectedServicesLabel;

  /// No description provided for @invoiceDetailsInvoiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes da Nota Fiscal'**
  String get invoiceDetailsInvoiceLabel;

  /// No description provided for @invoiceDetailsHospitalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Hospital'**
  String get invoiceDetailsHospitalLabel;

  /// No description provided for @invoiceDetailsAmountLabel.
  ///
  /// In pt, this message translates to:
  /// **'Valor'**
  String get invoiceDetailsAmountLabel;

  /// No description provided for @invoiceDetailsIssueDateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Data de solicitação'**
  String get invoiceDetailsIssueDateLabel;

  /// No description provided for @invoiceDetailsBillingDateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Data de emissão'**
  String get invoiceDetailsBillingDateLabel;

  /// No description provided for @invoiceDetailsDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Descrição'**
  String get invoiceDetailsDescriptionLabel;

  /// No description provided for @invoiceDetailsBillInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get invoiceDetailsBillInputTitle;

  /// No description provided for @invoiceDetailsScheduleInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Agendar Nota Fiscal'**
  String get invoiceDetailsScheduleInputTitle;

  /// No description provided for @invoiceDetailsDuplicateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Duplicar nota fiscal'**
  String get invoiceDetailsDuplicateInputTitle;

  /// No description provided for @invoiceStatusNotBilledLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não emitida'**
  String get invoiceStatusNotBilledLabel;

  /// No description provided for @invoiceStatusBillingRequestedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Emissão solicitada'**
  String get invoiceStatusBillingRequestedLabel;

  /// No description provided for @invoiceStatusCancellationRequestedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelamento solicitado'**
  String get invoiceStatusCancellationRequestedLabel;

  /// No description provided for @invoiceStatusCanceledLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelado'**
  String get invoiceStatusCanceledLabel;

  /// No description provided for @invoiceResendEmail.
  ///
  /// In pt, this message translates to:
  /// **'Email reenviado com sucesso'**
  String get invoiceResendEmail;

  /// No description provided for @invoiceStatusErrorLabel.
  ///
  /// In pt, this message translates to:
  /// **'Erro'**
  String get invoiceStatusErrorLabel;

  /// No description provided for @invoiceStatusWaitingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Aguardando Prefeitura'**
  String get invoiceStatusWaitingLabel;

  /// No description provided for @invoiceStatusCanceledOperationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelamento realizado pelo usuário'**
  String get invoiceStatusCanceledOperationLabel;

  /// No description provided for @invoiceStatusCancellationOperationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelamento solicitado pelo usuário'**
  String get invoiceStatusCancellationOperationLabel;

  /// No description provided for @defaultPdfLabel.
  ///
  /// In pt, this message translates to:
  /// **'PDF'**
  String get defaultPdfLabel;

  /// No description provided for @defaultXmlLabel.
  ///
  /// In pt, this message translates to:
  /// **'XML'**
  String get defaultXmlLabel;

  /// No description provided for @defaultResendLabel.
  ///
  /// In pt, this message translates to:
  /// **'Reenviar'**
  String get defaultResendLabel;

  /// No description provided for @defaultCharacterLimitationInputError.
  ///
  /// In pt, this message translates to:
  /// **'Limite de caracteres excedido'**
  String get defaultCharacterLimitationInputError;

  /// No description provided for @serviceDescriptionServiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Serviço'**
  String get serviceDescriptionServiceTitle;

  /// No description provided for @serviceDescriptionWichServiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Qual o serviço?'**
  String get serviceDescriptionWichServiceLabel;

  /// No description provided for @serviceDescriptionInformDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma descrição'**
  String get serviceDescriptionInformDescriptionLabel;

  /// No description provided for @serviceDescriptionWriteHereInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Escreva aqui...'**
  String get serviceDescriptionWriteHereInputHint;

  /// No description provided for @serviceDescriptionFavoritesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Favoritos:'**
  String get serviceDescriptionFavoritesLabel;

  /// No description provided for @serviceDescriptionContinueInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get serviceDescriptionContinueInputTitle;

  /// No description provided for @serviceDescriptionEmptyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Vazio'**
  String get serviceDescriptionEmptyLabel;

  /// No description provided for @patientServiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Serviço'**
  String get patientServiceTitle;

  /// No description provided for @patientWhichPatientLabel.
  ///
  /// In pt, this message translates to:
  /// **'Qual o paciente?'**
  String get patientWhichPatientLabel;

  /// No description provided for @patientInformNamePatientLabel.
  ///
  /// In pt, this message translates to:
  /// **'Insira um nome'**
  String get patientInformNamePatientLabel;

  /// No description provided for @patientWriteHereInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Insira aqui...'**
  String get patientWriteHereInputHint;

  /// No description provided for @insuranceServiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Serviço'**
  String get insuranceServiceTitle;

  /// No description provided for @insuranceSelectInsuranceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione seu convênio'**
  String get insuranceSelectInsuranceLabel;

  /// No description provided for @registerCompanyFinancialContactInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Qual o nome do contato financeiro?'**
  String get registerCompanyFinancialContactInputTitle;

  /// No description provided for @registerCompanyFinancialEmailInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Qual o email do contato financeiro?'**
  String get registerCompanyFinancialEmailInputTitle;

  /// No description provided for @registerCompanyFinancialPhoneTitle.
  ///
  /// In pt, this message translates to:
  /// **'Qual o telefone do contato financeiro?'**
  String get registerCompanyFinancialPhoneTitle;

  /// No description provided for @alertRegisterCompanyAlertClientCreatedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cliente criado com sucesso!'**
  String get alertRegisterCompanyAlertClientCreatedLabel;

  /// No description provided for @clientFlowEditDataInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Editar informações'**
  String get clientFlowEditDataInputTitle;

  /// No description provided for @clientFlowfantasyNameInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nome fantasia'**
  String get clientFlowfantasyNameInputLabel;

  /// No description provided for @clientFlowNewNameInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'Novo nome'**
  String get clientFlowNewNameInputLabel;

  /// No description provided for @clientFlowNewEmailInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Novo email'**
  String get clientFlowNewEmailInputTitle;

  /// No description provided for @clientFlowDefaultDescriptionFieldInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'Campo de descrição padrão'**
  String get clientFlowDefaultDescriptionFieldInputLabel;

  /// No description provided for @clientFlowInsertDescriptionInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma descrição (Opcional)'**
  String get clientFlowInsertDescriptionInputLabel;

  /// No description provided for @clientFlowEditClientInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Editar cliente'**
  String get clientFlowEditClientInputTitle;

  /// No description provided for @clientFlowTotalCaractersIndicatorLabel.
  ///
  /// In pt, this message translates to:
  /// **'{caracters}/{totalCaracters}'**
  String clientFlowTotalCaractersIndicatorLabel(
    Object caracters,
    Object totalCaracters,
  );

  /// No description provided for @clientSecondaryEmailLabel.
  ///
  /// In pt, this message translates to:
  /// **'Email Alternativo'**
  String get clientSecondaryEmailLabel;

  /// No description provided for @clientAddSecondaryEmailInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'+ Adicionar um email alternativo'**
  String get clientAddSecondaryEmailInputTitle;

  /// No description provided for @clientRemoveSecondaryEmailInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'- Remover email alternativo'**
  String get clientRemoveSecondaryEmailInputTitle;

  /// No description provided for @allServiceTabLabel.
  ///
  /// In pt, this message translates to:
  /// **'Todos'**
  String get allServiceTabLabel;

  /// No description provided for @connectionStateErrorConnectionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Houve um problema de conexão.'**
  String get connectionStateErrorConnectionLabel;

  /// No description provided for @connectionStateVerifyConnectionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Verifique se seu dispositivo esta conectado à internet.'**
  String get connectionStateVerifyConnectionLabel;

  /// No description provided for @connectionStateTryAgainInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get connectionStateTryAgainInputTitle;

  /// No description provided for @unbilledServiceTabLabel.
  ///
  /// In pt, this message translates to:
  /// **'Não faturado'**
  String get unbilledServiceTabLabel;

  /// No description provided for @emptyServiceListLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum serviço encontrado'**
  String get emptyServiceListLabel;

  /// No description provided for @bankDataTitle.
  ///
  /// In pt, this message translates to:
  /// **'Dados Bancários'**
  String get bankDataTitle;

  /// No description provided for @bankDataSelectBankInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Selecione seu Banco'**
  String get bankDataSelectBankInputTitle;

  /// No description provided for @bankDataSavedBankDataMessage.
  ///
  /// In pt, this message translates to:
  /// **'Dados salvos com sucesso'**
  String get bankDataSavedBankDataMessage;

  /// No description provided for @bankDataAgencyNumberInputError.
  ///
  /// In pt, this message translates to:
  /// **'Insira o número da agência'**
  String get bankDataAgencyNumberInputError;

  /// No description provided for @bankDataAccountNumberInputError.
  ///
  /// In pt, this message translates to:
  /// **'Insira o número da conta'**
  String get bankDataAccountNumberInputError;

  /// No description provided for @bankDataAccountExampleInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ex. 1181-9'**
  String get bankDataAccountExampleInputLabel;

  /// No description provided for @bankDataUpdateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar'**
  String get bankDataUpdateInputTitle;

  /// No description provided for @bankDataRegisterInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Registrar'**
  String get bankDataRegisterInputTitle;

  /// No description provided for @bankDataBankInputError.
  ///
  /// In pt, this message translates to:
  /// **'Selecione um banco'**
  String get bankDataBankInputError;

  /// No description provided for @invoiceStatusCopyInvoiceLabel.
  ///
  /// In pt, this message translates to:
  /// **'Copiar Nota Fiscal'**
  String get invoiceStatusCopyInvoiceLabel;

  /// No description provided for @selectBankLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lista de bancos ({amount})'**
  String selectBankLabel(Object amount);

  /// No description provided for @invoiceAddressLabel.
  ///
  /// In pt, this message translates to:
  /// **'Qual o local que prestou o serviço?'**
  String get invoiceAddressLabel;

  /// No description provided for @invoiceAddressServiceLocationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Caso o local de prestação de serviço seja diferente do local padrão do hospital/paciente, altere para o local correto.'**
  String get invoiceAddressServiceLocationLabel;

  /// No description provided for @invoiceAddressCurrentLocationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Local atual'**
  String get invoiceAddressCurrentLocationLabel;

  /// No description provided for @invoiceAddressAddNewLocationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar novo local'**
  String get invoiceAddressAddNewLocationLabel;

  /// No description provided for @invoiceAddressNextInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get invoiceAddressNextInputTitle;

  /// No description provided for @invoiceAddressLocalTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get invoiceAddressLocalTitle;

  /// No description provided for @invoiceAddressSearchTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Nota Fiscal'**
  String get invoiceAddressSearchTitle;

  /// No description provided for @invoiceAddressSearchStateSelectionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar estado'**
  String get invoiceAddressSearchStateSelectionLabel;

  /// No description provided for @invoiceAddressSearchCitySelectionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione o município'**
  String get invoiceAddressSearchCitySelectionLabel;

  /// No description provided for @invoiceAddressSearchInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Pesquisar'**
  String get invoiceAddressSearchInputTitle;

  /// No description provided for @invoiceAddressSearchListOfCitiesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Lista de municípios'**
  String get invoiceAddressSearchListOfCitiesLabel;

  /// No description provided for @invoiceAddressFailedCitiesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao obter cidades'**
  String get invoiceAddressFailedCitiesLabel;

  /// No description provided for @invoiceAddressFailedStatesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao obter estados'**
  String get invoiceAddressFailedStatesLabel;

  /// No description provided for @invoiceAddressInformCityInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe uma cidade'**
  String get invoiceAddressInformCityInputError;

  /// No description provided for @invoiceAddressInformPlaceInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um logradouro'**
  String get invoiceAddressInformPlaceInputError;

  /// No description provided for @invoiceAddressInformStateInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um estado'**
  String get invoiceAddressInformStateInputError;

  /// No description provided for @invoiceAddressInformNeighborhoodInputError.
  ///
  /// In pt, this message translates to:
  /// **'Informe um bairro'**
  String get invoiceAddressInformNeighborhoodInputError;

  /// No description provided for @addressFormViewDataAddressLabel.
  ///
  /// In pt, this message translates to:
  /// **'Dados do endereço'**
  String get addressFormViewDataAddressLabel;

  /// No description provided for @addressFormViewNeighborhoodInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Bairro'**
  String get addressFormViewNeighborhoodInputHint;

  /// No description provided for @addressFormViewCityInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Cidade'**
  String get addressFormViewCityInputHint;

  /// No description provided for @addressFormViewStateInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Estado'**
  String get addressFormViewStateInputHint;

  /// No description provided for @addressFormViewStreetInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Logradouro'**
  String get addressFormViewStreetInputHint;

  /// No description provided for @invoiceAddressSearchInformLocalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Informe o local que prestou o serviço.'**
  String get invoiceAddressSearchInformLocalLabel;

  /// No description provided for @defaultFinishedInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Finalizar'**
  String get defaultFinishedInputTitle;

  /// No description provided for @selectBankTitle.
  ///
  /// In pt, this message translates to:
  /// **'Selecione o Banco'**
  String get selectBankTitle;

  /// No description provided for @selectBankSearchBankLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pesquise por um banco na lista abaixo'**
  String get selectBankSearchBankLabel;

  /// No description provided for @alertInvoiceCompanyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Para solicitar Notas Fiscais a empresa precisa estar 100% regularizada. Veja o status em seu perfil na opção Abertura de Empresa'**
  String get alertInvoiceCompanyTitle;

  /// No description provided for @companyIsNotActiveTitle.
  ///
  /// In pt, this message translates to:
  /// **'Esta empresa não está ativa!'**
  String get companyIsNotActiveTitle;

  /// No description provided for @alertOpsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ops!'**
  String get alertOpsTitle;

  /// No description provided for @alertPickDateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Escolher'**
  String get alertPickDateInputTitle;

  /// No description provided for @registrationStepsYouDoNotYetHaveRegistration.
  ///
  /// In pt, this message translates to:
  /// **'O processo de abertura da sua empresa ainda não foi atualizado'**
  String get registrationStepsYouDoNotYetHaveRegistration;

  /// No description provided for @registrationStepsChoseAStepLabel.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma etapa'**
  String get registrationStepsChoseAStepLabel;

  /// No description provided for @registrationStepsToFinishLabel.
  ///
  /// In pt, this message translates to:
  /// **'Passos para concluir'**
  String get registrationStepsToFinishLabel;

  /// No description provided for @registrationStepsCompletesLabel.
  ///
  /// In pt, this message translates to:
  /// **'{completed}/{total} concluídas'**
  String registrationStepsCompletesLabel(Object completed, Object total);

  /// No description provided for @registrationStepsCompleteLabel.
  ///
  /// In pt, this message translates to:
  /// **'Completo'**
  String get registrationStepsCompleteLabel;

  /// No description provided for @registrationStepsCurrentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Atual'**
  String get registrationStepsCurrentLabel;

  /// No description provided for @registrationStepsRemainingLabel.
  ///
  /// In pt, this message translates to:
  /// **'Restantes'**
  String get registrationStepsRemainingLabel;

  /// No description provided for @registrationStepsSeeDocumentsWalletInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ver Meus documentos'**
  String get registrationStepsSeeDocumentsWalletInputTitle;

  /// No description provided for @registrationStepsEmitCertificateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Emitir Certificado Digital'**
  String get registrationStepsEmitCertificateInputTitle;

  /// No description provided for @registrationStepsConcludeInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Concluir'**
  String get registrationStepsConcludeInputTitle;

  /// No description provided for @alertStepsCertificateEmittedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Agendamento do certificado'**
  String get alertStepsCertificateEmittedMessage;

  /// No description provided for @alertStepsCertificateEmittedDescription.
  ///
  /// In pt, this message translates to:
  /// **'Se você já fez o agendamento do seu certificado, não é necessário repetir o processo, pois seu registro já está em nosso sistema.'**
  String get alertStepsCertificateEmittedDescription;

  /// No description provided for @alertStepsDocumentsLinkMessage.
  ///
  /// In pt, this message translates to:
  /// **'Vínculo PJ no CRM'**
  String get alertStepsDocumentsLinkMessage;

  /// No description provided for @alertStepsDocumentsLinkDescription.
  ///
  /// In pt, this message translates to:
  /// **'Olá Dr(a)! Gostaríamos de informar a importância de realizar o vínculo da sua empresa no CRM. Se ainda não realizou, nos chame no suporte que te auxiliamos.'**
  String get alertStepsDocumentsLinkDescription;

  /// No description provided for @alertSelectedCitiesDocumentsLinkDescription.
  ///
  /// In pt, this message translates to:
  /// **'Se você já tem o seu CRM Pessoa Física, agora pode vincular sua empresa ao CRM. O vínculo é obrigatório por lei, e necessário em maior parte dos locais de trabalho.\n\nSe você ainda não estiver usando sua PJ, podemos fazer isso posteriormente. Entre em contato com nossa equipe!'**
  String get alertSelectedCitiesDocumentsLinkDescription;

  /// No description provided for @alertIAgreeInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Estou Ciente'**
  String get alertIAgreeInputTitle;

  /// No description provided for @alertMakeContactInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Entrar em Contato'**
  String get alertMakeContactInputTitle;

  /// No description provided for @alertFailureLaunchUrlMessage.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o link no momento. Tente novamente mais tarde!'**
  String get alertFailureLaunchUrlMessage;

  /// No description provided for @npsEvaluateLabel.
  ///
  /// In pt, this message translates to:
  /// **'Avaliar'**
  String get npsEvaluateLabel;

  /// No description provided for @npsNpsDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Em uma escala de 0 a 10, qual é a chance de você indicar a Caveo para alguém?'**
  String get npsNpsDescriptionLabel;

  /// No description provided for @npsCommentDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Deixe um comentário para nós (Opcional)'**
  String get npsCommentDescriptionLabel;

  /// No description provided for @npsCommentInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Escreva aqui ...'**
  String get npsCommentInputHint;

  /// No description provided for @npsCommentInputError.
  ///
  /// In pt, this message translates to:
  /// **'* Dê uma nota para a Caveo'**
  String get npsCommentInputError;

  /// No description provided for @npsSendInputLabel.
  ///
  /// In pt, this message translates to:
  /// **'Enviar'**
  String get npsSendInputLabel;

  /// No description provided for @npsInfoEvaluateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Avaliar'**
  String get npsInfoEvaluateInputTitle;

  /// No description provided for @npsInfoEvaluateTitleLabel.
  ///
  /// In pt, this message translates to:
  /// **'Está curtindo nosso app?'**
  String get npsInfoEvaluateTitleLabel;

  /// No description provided for @npsInfoDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Faça uma avaliação da sua experiência. O seu feedback é muito importante para nós melhorarmos cada vez mais!'**
  String get npsInfoDescriptionLabel;

  /// No description provided for @alertNpsConfirmRefuseTitleLabel.
  ///
  /// In pt, this message translates to:
  /// **'Sua opinião é importante!'**
  String get alertNpsConfirmRefuseTitleLabel;

  /// No description provided for @alertNpsConfirmRefuseDescriptionLabel.
  ///
  /// In pt, this message translates to:
  /// **'Você realmente gostaria de não avaliar?'**
  String get alertNpsConfirmRefuseDescriptionLabel;

  /// No description provided for @alertNpsRefuseEvaluateInputTitle.
  ///
  /// In pt, this message translates to:
  /// **'Não avaliar'**
  String get alertNpsRefuseEvaluateInputTitle;

  /// No description provided for @alertNpsSuccessTitleLabel.
  ///
  /// In pt, this message translates to:
  /// **'Feedback enviado com sucesso!'**
  String get alertNpsSuccessTitleLabel;

  /// No description provided for @homeViewDigitalCertificateMessage.
  ///
  /// In pt, this message translates to:
  /// **'Ei! Seu certificado digital está quase vencendo. Para evitar qualquer interrupção na emissão de suas notas, clique no botão abaixo e agende a renovação. 😊'**
  String get homeViewDigitalCertificateMessage;

  /// No description provided for @homeViewDigitalCertificateConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Agendar Minha Renovação'**
  String get homeViewDigitalCertificateConfirm;

  /// No description provided for @homeViewDigitalCertificateExpiredMessage.
  ///
  /// In pt, this message translates to:
  /// **'Seu certificado digital expirou, e a emissão de notas fiscais foi bloqueada. Para resolver isso rapidamente, clique no botão abaixo e faça a renovação agora.'**
  String get homeViewDigitalCertificateExpiredMessage;

  /// No description provided for @homeViewDigitalCertificateExpiredAlertTitle.
  ///
  /// In pt, this message translates to:
  /// **'Certificado Digital Vencido!'**
  String get homeViewDigitalCertificateExpiredAlertTitle;

  /// No description provided for @overdueTaxesExpiringMessage.
  ///
  /// In pt, this message translates to:
  /// **'Lembre-se de voltar até dia 20 para realizar o pagamento dos seus impostos'**
  String get overdueTaxesExpiringMessage;

  /// No description provided for @overdueTaxesExpiredMessage.
  ///
  /// In pt, this message translates to:
  /// **'Ei! Você esqueceu de pagar seus impostos e eles venceram no dia {date} Você pode recalcular e pagar agora!'**
  String overdueTaxesExpiredMessage(Object date);

  /// No description provided for @alertFirstInvoiceIssuedTitle.
  ///
  /// In pt, this message translates to:
  /// **'Parabéns pela sua \nprimeira Nota Fiscal 🎉  '**
  String get alertFirstInvoiceIssuedTitle;

  /// No description provided for @alertInvoiceIssuedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Até o momento, você tem cerca de {total_estimated_tribute} em impostos a serem pagos no próximo mês.\n\nAs guias com os valores totais estarão disponíveis na aba Impostos até o dia 20 de {current_month} para você pagar de forma simples e rápida.'**
  String alertInvoiceIssuedMessage(
    Object current_month,
    Object total_estimated_tribute,
  );

  /// No description provided for @concurrentFirstInvoiceIssueTitle.
  ///
  /// In pt, this message translates to:
  /// **'Sua Nota Fiscal foi \nsolicitada! 🎉'**
  String get concurrentFirstInvoiceIssueTitle;

  /// No description provided for @alertTaxesRecalculatedTitle.
  ///
  /// In pt, this message translates to:
  /// **'Seus tributos foram recalculados com sucesso!'**
  String get alertTaxesRecalculatedTitle;

  /// No description provided for @alertTaxesRecalculatedMessage.
  ///
  /// In pt, this message translates to:
  /// **'Muito bem! Seus impostos foram recalculados e já estão prontos para pagamento novamente.'**
  String get alertTaxesRecalculatedMessage;

  /// No description provided for @okLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ok ;)'**
  String get okLabel;

  /// No description provided for @viewRecalculatedTaxes.
  ///
  /// In pt, this message translates to:
  /// **'Ver tributos'**
  String get viewRecalculatedTaxes;

  /// No description provided for @confirmTaxesRecalculationTitle.
  ///
  /// In pt, this message translates to:
  /// **'Você tem certeza que deseja recalcular os seus tributos?'**
  String get confirmTaxesRecalculationTitle;

  /// No description provided for @confirmTaxesRecalculationMessage.
  ///
  /// In pt, this message translates to:
  /// **'Essa ação não pode ser desfeita e, se você já tiver pago uma dessas guias, uma cobrança em duplicidade poderá ser gerada.'**
  String get confirmTaxesRecalculationMessage;

  /// No description provided for @confirmTaxesRecalculationButton.
  ///
  /// In pt, this message translates to:
  /// **'Sim, recalcular tributos'**
  String get confirmTaxesRecalculationButton;

  /// No description provided for @taxesRecalculatedErrorTitle.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível recalcular os seus tributos!'**
  String get taxesRecalculatedErrorTitle;

  /// No description provided for @taxesRecalculatedErrorMessage.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, entre em contato com o nosso time de atendimento.'**
  String get taxesRecalculatedErrorMessage;

  /// No description provided for @taxesRecalculatedErrorButton.
  ///
  /// In pt, this message translates to:
  /// **'Ir para WhatsApp'**
  String get taxesRecalculatedErrorButton;

  /// No description provided for @forbiddenToChangeAddressMessage.
  ///
  /// In pt, this message translates to:
  /// **'Não é possível alterar o local do serviço no seu município devido às regras da prefeitura. \n\n Se precisar informar um endereço diferente, inclua-o na descrição da Nota Fiscal.'**
  String get forbiddenToChangeAddressMessage;

  /// No description provided for @expiredTaxesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tributos Vencidos'**
  String get expiredTaxesLabel;
}

class _LocalizationDelegate extends LocalizationsDelegate<Localization> {
  const _LocalizationDelegate();

  @override
  Future<Localization> load(Locale locale) {
    return SynchronousFuture<Localization>(lookupLocalization(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_LocalizationDelegate old) => false;
}

Localization lookupLocalization(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'pt':
      return LocalizationPt();
  }

  throw FlutterError(
    'Localization.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
