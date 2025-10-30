import 'package:flutter/foundation.dart';
// import removido: '../../.env.dart' as env;

class Constants {
  static const String playStore = 'market://details?id=br.com.caveo.app';
  static const String caveoUrl = 'https://www.caveo.com.br/';
  static const String appStore =
      'itms-apps://apps.apple.com/us/app/caveo/id1581351235';

  static const int maxCharacterTextField = 1000;
  static const int maxMinutesTimer = 5;
  static const String timerLabelStorage = 'failure_letsbank_timer';
  static const String isFirstAccessKeyStorage = 'is_first_access';
  static const String documentCollectedKeyStorage = 'document_collected';
  static const String emailKeyStorage = 'email_storage';
  static const String passwordKeyStorage = 'password_storage';
  static const String activeBankingAccountStorage = 'active_banking_account';
  static const String isFirstTimeSeeingOnboardingBankingStorage =
      'is_first_time_seeing_onboarding_banking';

  static const String plusSignalLabel = '+';
  static const String smallerSignalLabel = '-';

  static const int firstItem = 1;
  static const int secondItem = 2;
  static const String profitLabel = 'LU';
  static const String taxLabel = 'TX';
  static const String expenseTaxType = 'expenses';

  static const String cpfMask = '000.000.000-00';
  static const String zipCodeMask = '00000-000';
  static const String cnpjMask = '00.000.000/0000-00';
  static const String phoneNumberMask = '(00) 0 0000-0000';
  static const String landlinePhoneMask = '(00) 0000-0000';

  static const String _imagesPath = 'assets/images';
  static const String _pngImagesPath = 'assets/images/png';
  static const String _svgImagesPath = 'assets/images/svg';

  static const String mixPanelToken = '7c7168e6bc1b88aefbe3af5f7ceb2622';
  static const String oneSignalToken = '99c838c0-4cfc-4036-8b18-6b731ad24f71';
  static const String uxCamKey = '77o5vgty6eq9mst';

  static const String schedulingVideoLink =
      'https://caveo-production.s3.amazonaws.com/video_agendamento_certificado_digital.mp4';

  static const String termsOfUse =
      '$linkPdf/Termos_de_Uso_Caveo_Versao6_12-11-2024.pdf';
  static const String contractOfUse =
      'https://admin.caveo.com.br/contrato-prestacao-servico';

    static const String baseApiUrlStaging = 'https://admin.dev.caveo.com.br';
    static const String baseApiUrlProduction = 'https://admin.dev.caveo.com.br';
    static const String baseAdminUrlProduction = 'https://admin.caveo.com.br';
    static const String baseApiBankingAccountsStaging = 'https://api.dev.caveo.com.br/caveo-banking-accounts';
    static const String baseApiBankingAccountsProduction = 'https://api.dev.caveo.com.br/caveo-banking-accounts';
    static const String baseApiBankingTransfersStaging = 'https://api.dev.caveo.com.br/caveo-banking-transactions';
    static const String baseApiBankingTransfersProduction = 'https://api.dev.caveo.com.br/caveo-banking-transactions';
    static const String apiKeyFaceReconStaging = '95ffca18-9345-41c6-b6b8-f4eb7f4d37c5';
    static const String apiKeyFaceReconProduction = 'b59dba62-7cc1-4275-9352-37846dd0b129';
    static const String apiKeyDeviceScanStaging = '46e0cdba-1b34-4821-966a-0b022a24cabb';
    static const String apiKeyDeviceScanProduction = 'b59dba62-7cc1-4275-9352-37846dd0b129';
    static const String baseApiCommunicationServiceStaging = 'https://api.dev.caveo.com.br/communication-service';
    static const String baseApiCommunicationServiceProduction = 'https://api.dev.caveo.com.br/communication-service';
    static const String baseApiPainelAdminApiStaging = 'https://api.dev.caveo.com.br/painel-admin-api/api';
    static const String baseApiPainelAdminApiProduction = 'https://api.dev.caveo.com.br/painel-admin-api/api';
    static const String baseApiAccountingStaging = 'http://localhost:3060';
    static const String baseApiAccountingProduction = 'https://api.dev.caveo.com.br/caveo-accounting';
    static const String apiKeyFaceReconAccountAuthorizationStaging = '23feb744-9cfb-4901-99d6-08d7caf88ec2';
    static const String apiKeyFaceReconAccountAuthorizationProduction = 'b3f6d6a4-46ff-4a06-98d3-0c7d262e1f07';
    static const String apiKeyOcrStaging = '49a000e6-0385-4d26-bfef-3ead996b1f6c';
    static const String apiKeyOcrProduction = '0b8582b8-3dcc-449f-be42-c4c49bc46b1c';
    static const String linkPdf = '[baseApiUrlStaging]/termsOfUseAndPrivacyPolicies';
  static const String privacyPolicy =
      '$linkPdf/Politica_de_Privacidade_CAVEO_Versao4_12-11-2024.pdf';
  static const String stripeSuccessParam = '/successful-subscription-renewal';

  static const String urlDrive =
      'https://drive.google.com/drive/mobile/folders/1QKoN1z7QfZLCpdpxWzrcxaDlBczQzkiF';

  //scripts
  static const String removeDriveHeaderScript =
      'document.getElementsByClassName("a-s-tb-sc-Ja-Q a-s-tb-sc-Ja-Q-Nm a-s-tb-Pe-Q")[0].style.display = "none"';
  static const String removeStripeHeaderScript =
      'document.getElementsByClassName("Box-root Padding-horizontal--20 Padding-vertical--16 Flex-flex Flex-alignItems--center")[0].style.display = "none"';

  //images
  static const String imgPaymentPath = '$_svgImagesPath/img_payment.svg';
  static const String imgLatePaymentPath =
      '$_svgImagesPath/img_late_payment.svg';
  static const String imgHandPhonePath = '$_svgImagesPath/img_hand_phone.svg';
  static const String imgHandReportPath = '$_svgImagesPath/img_hand_report.svg';
  static const String imgReportDataPath = '$_svgImagesPath/img_report_data.svg';
  static const String imgDoctorAndPhonePath =
      '$_pngImagesPath/img_doctor_and_phone.png';

  static const String imgDoctorPath = '$_svgImagesPath/medico.svg';
  static const String imgNotificationPath =
      '$_svgImagesPath/img_notification.svg';
  static const String imgHandDocumentPath =
      '$_svgImagesPath/img_hand_document.svg';
  static const String imgHandMoney = '$_svgImagesPath/img_hand_money.svg';
  static const String imgEvaluatePath = '$_svgImagesPath/img_evaluate.svg';

  static const String imgStatusPaymentPath =
      '$_pngImagesPath/ic_payment_status.png';
  static const String imgEmptyListPath = 'assets/servico-empty.png';
  static const String lottieLoadingPath = 'assets/lottie_loading.json';

  static const String svgBorealDark = '$_svgImagesPath/boreal_dark.svg';

  static const String subscriptionPath = '$_svgImagesPath/subscription.svg';
  static const String icCheckPagePath = '$_svgImagesPath/ic_check_page.svg';
  static const String icCheck = '$_svgImagesPath/ic_check.svg';
  static const String icTodoPath = '$_svgImagesPath/ic_todo.svg';
  static const String icDoctorPath = '$_svgImagesPath/ic_doctor.svg';
  static const String icMagnifierPath = '$_svgImagesPath/ic_magnifier.svg';
  static const String caveoIconPath = '$_imagesPath/caveo_icon.png';
  static const String icPagesPath = '$_svgImagesPath/ic_pages.svg';
  static const String icCertificatePath = '$_svgImagesPath/ic_certificate.svg';
  static const String icLicensePersonPath =
      '$_svgImagesPath/ic_license_person.svg';
  static const String icDeleteCustomerPath =
      '$_svgImagesPath/ic_delete_customer.svg';
  static const String icClonePath = '$_svgImagesPath/ic_clone.svg';
  static const String icPdfPath = '$_pngImagesPath/ic_pdf.png';
  static const String icXmlPath = '$_pngImagesPath/ic_xml.png';
  static const String icResendPath = '$_pngImagesPath/ic_resend.png';
  static const String icUserPlaceholderPath = '$_svgImagesPath/ic_user.svg';
  static const String icLockerPath = '$_svgImagesPath/ic_locker.svg';
  static const String icRedClosePath = '$_svgImagesPath/ic_red_close.svg';
  static const String icAmandaPath = '$_pngImagesPath/amanda.png';
  static const String icCaveoCommunity = '$_pngImagesPath/caveo_community.png';
  static const String icOutlinedSheetPath =
      '$_svgImagesPath/outlined_sheet.svg';
  static const String icClockPath = '$_svgImagesPath/ic_clock.svg';
  static const String icClockFilledPath = '$_svgImagesPath/ic_clock_filled.svg';
  static const String icArrowUpPath = '$_svgImagesPath/ic_arrow_up.svg';
  static const String icArrowDownPath = '$_svgImagesPath/ic_arrow_down.svg';
  static const String icImageThumbPath = '$_svgImagesPath/ic_image_thumb.svg';
  static const String icPdfThumbPath = '$_svgImagesPath/ic_pdf_thumb.svg';
  static const String icArrowLeftPath = '$_svgImagesPath/ic_arrow_left.svg';
  static const String icRecentClock = '$_svgImagesPath/ic_recent_clock.svg';
  static const String icCaveoSmilePath = '$_svgImagesPath/ic_caveo_smile.svg';
  static const String icDocument = '$_svgImagesPath/ic_document.svg';
  static const String icDocumentSingle =
      '$_svgImagesPath/ic_document_single.svg';
  static const String icDocumentsSafePath =
      '$_svgImagesPath/ic_documents_safe.svg';
  static const String imCardPath = '$_pngImagesPath/ic_credit_card.png';
  static const String icAddHospitalPath = '$_svgImagesPath/ic_add_hospital.svg';
  static const String icExpensesPath = '$_svgImagesPath/ic_expenses.svg';
  static const String icSheetBillPath = '$_svgImagesPath/ic_sheet_bill.svg';
  static const String icSheetPaymentPath =
      '$_svgImagesPath/ic_sheet_payment.svg';

  static const String icSheetMoneyPath = '$_svgImagesPath/ic_sheet_money.svg';
  static const String icAddressPath = '$_svgImagesPath/ic_address.svg';
  static const String icMoneyBagPath = '$_svgImagesPath/ic_money_bag.svg';
  static const String icCoin = '$_svgImagesPath/ic_coin.svg';
  static const String icSheetPercentPath =
      '$_svgImagesPath/ic_sheet_percent.svg';
  static const String icCaveoPath = '$_svgImagesPath/ic_caveo.svg';
  static const String icCaveoLogoPath = '$_svgImagesPath/ic_caveo_logo.svg';
  static const String icCaveoLogoPathGradient =
      '$_svgImagesPath/ic_caveo_logo_gradient.svg';
  static const String icCompletedPath = '$_svgImagesPath/ic_completed.svg';
  static const String icHandBagPath = '$_svgImagesPath/ic_hand_bag.svg';
  static const String icSmilePath = '$_svgImagesPath/ic_smile.svg';
  static const String icCardPath = '$_svgImagesPath/ic_card.svg';
  static const String icBagPath = '$_svgImagesPath/ic_bag.svg';
  static const String icShortCaveoPath = '$_svgImagesPath/ic_short_caveo.svg';
  static const String icOriginalCaveoPath =
      '$_svgImagesPath/ic_original_caveo.svg';
  static const String icPaperMoneyPath = '$_svgImagesPath/ic_paper_money.svg';
  static const String icAngleLeftPath = '$_svgImagesPath/ic_angle_left.svg';
  static const String icAngleRight = '$_svgImagesPath/ic_angle_right_1.svg';
  static const String icAngleRightPath = '$_svgImagesPath/ic_angle_right.svg';
  static const String icAngleDownPath = '$_svgImagesPath/ic_angle_down.svg';
  static const String icHomePath = '$_svgImagesPath/ic_home.svg';
  static const String icPizzaChartPath = '$_svgImagesPath/ic_pizza_chart.svg';
  static const String icBellPath = '$_svgImagesPath/ic_bell.svg';
  static const String icOpenEyePath = '$_svgImagesPath/ic_open_eye.svg';
  static const String icCloseEyePath = '$_svgImagesPath/ic_close_eye.svg';
  static const String icHideValueAccountPath =
      '$_svgImagesPath/ic_hide_value_account.svg';
  static const String icDolarPath = '$_svgImagesPath/ic_dolar.svg';
  static const String icDocumentPath = '$_svgImagesPath/ic_document.svg';
  static const String icStrokeDocumentPath =
      '$_svgImagesPath/ic_stroke_document.svg';
  static const String icCameraPath = '$_svgImagesPath/ic_camera.svg';
  static const String icCameraOnboardingPath =
      '$_svgImagesPath/ic_camera_onboarding.svg';
  static const String icSuitcasePath = '$_svgImagesPath/ic_suitcase.svg';
  static const String icPersonPath = '$_svgImagesPath/ic_person.svg';
  static const String icHospitalPath = '$_svgImagesPath/ic_hospital.svg';
  static const String icDocumentMoneyPath =
      '$_svgImagesPath/ic_document_money.svg';
  static const String icDocumentEditionPath =
      '$_svgImagesPath/ic_document_edition.svg';
  static const String icBuildingPath = '$_svgImagesPath/ic_building.svg';
  static const String icLogoutPath = '$_svgImagesPath/ic_logout.svg';
  static const String icBankMoneyPath = '$_svgImagesPath/ic_bank_money.svg';
  static const String icDocumentsStackPath =
      '$_svgImagesPath/ic_documents_stack.svg';
  static const String icCircleInterrogationPath =
      '$_svgImagesPath/ic_circle_interrogation.svg';
  static const String icProfilePath = '$_svgImagesPath/ic_profile.svg';
  static const String icMailPath = '$_svgImagesPath/ic_mail.svg';
  static const String icTelephonePath = '$_svgImagesPath/ic_telephone.svg';
  static const String icDocumentProfilePath =
      '$_svgImagesPath/ic_document_profile.svg';
  static const String icCompanyPath = '$_svgImagesPath/ic_company.svg';
  static const String icBagProfilePath = '$_svgImagesPath/ic_bag_profile.svg';
  static const String icCalendarPath = '$_svgImagesPath/ic_calendar.svg';
  static const String icIssuerPath = '$_svgImagesPath/ic_issuer.svg';
  static const String icDownloadPath = '$_svgImagesPath/ic_download.svg';
  static const String icCopyCodePath = '$_svgImagesPath/ic_copy_code.svg';
  static const String icCopyPix = '$_svgImagesPath/ic_copy_pix.svg';
  static const String icPix = '$_svgImagesPath/ic_pix.svg';

  static const String rgPath = '$_svgImagesPath/rg.svg';
  static const String cnhPath = '$_svgImagesPath/cnh.svg';
  static const String icCodePaymentPath = '$_svgImagesPath/ic_code_payment.svg';
  static const String icCoinValuePath = '$_svgImagesPath/ic_coin_value.svg';
  static const String icHandCoin = '$_svgImagesPath/ic_hand_coin.svg';
  static const String icRecalculatedTax =
      '$_svgImagesPath/ic_recalculated_tax.svg';
  static const String icPaymentPath = '$_svgImagesPath/ic_payment.svg';
  static const String icDividerPath = '$_svgImagesPath/ic_divider.svg';
  static const String icMessagePath = '$_svgImagesPath/ic_message.svg';
  static const String icFolderPath = '$_svgImagesPath/ic_folder.svg';
  static const String icSituationPath = '$_svgImagesPath/ic_situation.svg';
  static const String icLocalPath = '$_svgImagesPath/ic_local.svg';
  static const String icCompanyActivityPath =
      '$_svgImagesPath/ic_company_activity.svg';
  static const String icSheet = '$_svgImagesPath/ic_sheet.svg';
  static const String icRequestedPath = '$_svgImagesPath/ic_requested.svg';
  static const String icProcessingPath = '$_svgImagesPath/ic_processing.svg';
  static const String icCanceledPath = '$_svgImagesPath/ic_canceled.svg';
  static const String icSuccessInvoicingPath =
      '$_svgImagesPath/ic_success_invoicing.svg';
  static const String icErrorInvoicingPath =
      '$_svgImagesPath/ic_error_invoicing.svg';
  static const String icBankPath = '$_svgImagesPath/ic_bank.svg';
  static const String icBankOutline = '$_svgImagesPath/ic_bank_outline.svg';
  static const String icDotPath = '$_svgImagesPath/ic_dot.svg';
  static const String icWarning = '$_svgImagesPath/ic_warning.svg';
  static const String icError3d = '$_svgImagesPath/ic_error_3d.svg';
  static const String icTerms = '$_svgImagesPath/ic_terms.svg';
  static const String icEmail = '$_svgImagesPath/ic_email.svg';
  static const String icArrowBack = '$_svgImagesPath/ic_arrow_back.svg';
  static const String icCalendar3d = '$_svgImagesPath/ic_calendar_3d.svg';
  static const String icCalendar3dYellow =
      '$_svgImagesPath/ic_calendar_3d_yellow.svg';
  static const String icAttention3dYellow =
      '$_svgImagesPath/ic_attention_yellow.svg';
  static const String icAttention = '$_svgImagesPath/ic_attention.svg';
  static const String icTransfer = '$_svgImagesPath/ic_transfer.svg';
  static const String icReceipt = '$_svgImagesPath/ic_receipt.svg';
  static const String icChevronRight = '$_svgImagesPath/ic_chevron_right.svg';
  static const String icActiveIndicator =
      '$_svgImagesPath/ic_active_indicator.svg';

  static const String icServiceOthers = '$_svgImagesPath/ic_others.svg';
  static const String icServiceParticular = '$_svgImagesPath/ic_particular.svg';
  static const String icServiceHealthInsurance =
      '$_svgImagesPath/ic_health_insurance.svg';
  static const String icServiceDuty = '$_svgImagesPath/ic_medical_duty.svg';
  static const String icService6Hours = '$_svgImagesPath/ic_6_hours.svg';
  static const String icService8Hours = '$_svgImagesPath/ic_8_hours.svg';
  static const String icService12Hours = '$_svgImagesPath/ic_12_hours.svg';
  static const String icService16Hours = '$_svgImagesPath/ic_16_hours.svg';
  static const String icService24Hours = '$_svgImagesPath/ic_24_hours.svg';
  static const String imgPendingInvoice =
      '$_imagesPath/png/img_pending_invoice.png';

  static const String imgDocumentsSent =
      '$_pngImagesPath/img_documents_sent.png';
  static const String imgDocumentAnalysis =
      '$_pngImagesPath/img_document_analysis.png';
  static const String imgCompanyOpening =
      '$_pngImagesPath/img_company_opening.png';
  static const String imgDocumentsEmission =
      '$_pngImagesPath/img_documents_emission.png';
  static const String imgCompanyRegularization =
      '$_pngImagesPath/img_company_regularization.png';
  static const String imgStepsFinished =
      '$_pngImagesPath/img_steps_finished.png';
  static const String imgConfetti = '$_svgImagesPath/img_confetti.svg';
  static const String calculatorIcon = '$_svgImagesPath/calculator.svg';
  static const String indefiniteIcon = '$_svgImagesPath/indefinite.svg';
  static const String paymentsBudgetIcon =
      '$_svgImagesPath/payments_budget.svg';
  static const String percentIcon = '$_svgImagesPath/percent.svg';
  static const String refreshIcon = '$_svgImagesPath/refresh.svg';
  static const String caveoAccent = '$_svgImagesPath/ic_caveo_accent.svg';
  static const String invoiceIcon = '$_svgImagesPath/invoice_icon.svg';
  static const String payTaxesIcon = '$_svgImagesPath/pay_taxes_icon.svg';
  static const String pixIcon = '$_svgImagesPath/pix_icon.svg';
  static const String servicesIcon = '$_svgImagesPath/services_icon.svg';
  static const String reportsIcon = '$_svgImagesPath/reports_icon.svg';
  static const String simulatorIcon = '$_svgImagesPath/simulator_icon.svg';
  static const String statementsIcon = '$_svgImagesPath/statements_icon.svg';
  static const String documentsIcon = '$_svgImagesPath/documents_icon.svg';
  static const String automaticPaymentMockup =
      '$_pngImagesPath/automatic_payment_mockup.png';
  static const String borealBackground = '$_pngImagesPath/boreal.png';
  static const String icUploadedFileSuccess =
      '$_svgImagesPath/ic_file_uploaded_success.svg';
  static const String icUploadedFileError =
      '$_svgImagesPath/ic_file_uploaded_error.svg';
  static const String icCurrencyExchange = '$_svgImagesPath/ic_currency_exchange.svg';
  static const String icPayTaxes = '$_svgImagesPath/ic_pay_taxes.svg';
  static const String icTimer = '$_svgImagesPath/ic_timer.svg';
  //Animations
  static const String congratulationsOpenCompanyAnimation =
      '$_imagesPath/congratulations_open_company_animation.json';

  static const String phoneMask = '(00) 00000-0000';
  static const regexPhoneNumber = r'[0-9]';
  static const pdfExtension = 'pdf';

  static const endFormPosition = 'end';
  static const maxBytesLenghtFile = 2000000;

  static const defaultCompanyStatus = 2;

  static const healthInsuranceService = 'Convênio';
  static const particularService = 'Particular';
  static const dutyService = 'Plantão';

  static const saoPauloPositionList = 23;

  //KEYS
  static Key? get debugUniqueKey => kDebugMode ? UniqueKey() : null;
  static const String switchWidgetKey = 'switch';
  static const String loadingWidgetKey = 'loading';

  static const String zipCodeType = 'cep';
  static const String textType = 'text';
  static const String numberType = 'number';
  static const String cityType = 'cidade';
  static const String stateType = 'estado';
  static const String districtType = 'bairro';
  static const String streetType = 'rua';
  static const String companyNumberType = 'cnpj';
  static const String phoneType = 'telefone';
  static const String documentType = 'cpf';
  static const String imageHelperType = 'image_helper';
  static const String bannerStart = 'banner_start';
  static const String bannerEnd = 'banner_end';

  static const String healthInsuranceDescription = 'Convênio';
  static const String particularDescription = 'Particular';
  static const String dutyDescription = 'Plantão';
  static const String othersDescription = 'Outros';
  static const String sixHoursDutyDescription = '6 horas';
  static const String eigthHoursDutyDescription = '8 horas';
  static const String halfDutyDescription = '12 horas';
  static const String sixteenHoursDutyDescription = '16 horas';
  static const String fullDutyDescription = '24 horas';

  //INVOICES STATUS
  static const String invoiceStatusBilled = 'FATURADO';
  static const String invoiceStatusNotInvoice = 'NAO_FATURADO';
  static const String invoiceStatusBillingRequested = 'FATURAMENTO_SOLICITADO';
  static const String invoiceStatusRequestedCancel = 'CANCELAMENTO_SOLICITADO';
  static const String invoiceStatusCancel = 'CANCELADO';
  static const String invoiceStatusErrorInvoice = 'ERROR_FATURAMENTO';
  static const String invoiceStatusErrorCancel = 'ERROR_CANCELAMENTO';
  static const String invoiceStatusError = 'ERROR';

  // Highlighted Text View
  static const String sentenceKey = 'sentence';
  static const String decoratedKey = 'decorated';

  // Whatsapp
  static const String whatsappDigigitalCertificateIssuer = '551135396735';
  static const String whatsappGeneralContact = '5511974952021';
}
