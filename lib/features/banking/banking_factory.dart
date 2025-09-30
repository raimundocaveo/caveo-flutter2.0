import 'package:flutter/widgets.dart';

import '../../api/routes/banking_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../../api/routes/taxes_routes.dart';
import '../../shared/services/v2/async_http_client.dart';
import '../automatic_transfer/data/repositories/get_configs.dart';
import '../automatic_transfer/data/repositories/get_configs_impl.dart';
import '../automatic_transfer/data/repositories/save_automatic_transfer_config.dart';
import '../automatic_transfer/data/repositories/save_automatic_transfer_config_impl.dart';
import '../profile/uses_cases/profile_use_case.dart';
import '../taxes/use_cases/get_current_month_taxes_by_status_use_case.dart';
import 'account_details/account_details_view.dart';
import 'list_taxes/list_taxes_view_controller.dart';
import 'list_taxes/list_taxes_view_model.dart';
import 'onboarding_banking/onboarding_banking_view.dart';
import 'pay_taxes/pay_taxes_view_controller.dart';
import 'pay_taxes/pay_taxes_view_model.dart';
import 'pay_taxes_confirmation/pay_taxes_confirmation_view_controller.dart';
import 'pay_taxes_confirmation/pay_taxes_confirmation_view_model.dart';
import 'pix_claim/pix_claim_view.dart';
import 'pix_key_registration/pix_key_registration_view_controller.dart';
import 'pix_key_registration/pix_key_registration_view_model.dart';
import 'statement_details/statement_details_view_controller.dart';
import 'statement_details/statement_details_view_model.dart';
import 'statements/statements_view_controller.dart';
import 'statements/statements_view_model.dart';
import 'tax_details/taxes_details_confirmation_view_controller.dart';
import 'tax_details/taxes_details_confirmation_view_model.dart';
import 'transfer_request/transfer_request_amount/transfer_request_amount_view_controller.dart';
import 'transfer_request/transfer_request_amount/transfer_request_amount_view_model.dart';
import 'transfer_request/transfer_request_confirmation/transfer_request_confirmation_view_controller.dart';
import 'transfer_request/transfer_request_confirmation/transfer_request_confirmation_view_model.dart';
import 'transfer_request/transfer_request_key/transfer_request_key_view_controller.dart';
import 'transfer_request/transfer_request_key/transfer_request_key_view_model.dart';
import 'transfer_request/transfer_request_response/transfer_request_response_view_controller.dart';
import 'transfer_request/transfer_request_response/transfer_request_response_view_model.dart';
import 'use_cases/check_authorized_pix_key_use_case.dart';
import 'use_cases/confirm_2fa_pix_use_case.dart';
import 'use_cases/confirm_2fa_taxes_use_case.dart';
import 'use_cases/create_outgoing_pix_use_case.dart';
import 'use_cases/get_all_taxes_use_case.dart';
import 'use_cases/get_automatic_payment_status_use_case.dart';
import 'use_cases/get_bank_account_status_use_case.dart';
import 'use_cases/get_bank_account_use_case.dart';
import 'use_cases/get_banking_tax_by_id.dart';
import 'use_cases/get_monthly_billing_use_case.dart';
import 'use_cases/get_paid_early_taxes_use_case.dart';
import 'use_cases/get_paid_payments_summary_use_case.dart';
import 'use_cases/get_paid_taxes_montly_use_case.dart';
import 'use_cases/get_payment_summary_use_case.dart';
import 'use_cases/get_pix_key_info_use_case.dart';
import 'use_cases/get_pix_key_options_use_case.dart';
import 'use_cases/get_pix_key_use_case.dart';
import 'use_cases/get_statement_by_transaction_key_use_case.dart';
import 'use_cases/get_statements_use_case.dart';
import 'use_cases/get_transactions_limits_use_case.dart';
import 'use_cases/get_user_profile_use_case.dart';
import 'use_cases/pay_banking_taxes_use_case.dart';
import 'use_cases/reissue_taxes_use_case.dart';
import 'use_cases/set_automatic_payment_status_use_case.dart';
import 'use_cases/tax_simulator_use_case.dart';
import 'use_cases/tax_simulator_without_billing_use_case.dart';
import 'use_cases/transfer_pix_use_case.dart';
import 'use_cases/update_tax_status_use_case.dart';

class BankingFactory {
  static const String listTaxesRoute = '/list_taxes';
  static const String payTaxesRoute = '/pay_taxes';
  static const String payTaxesConfirmationRoute = '/pay_taxes_confirmation';
  static const String taxDetailRoute = '/tax_detail';
  static const String transferRequestKeyRoute = '/transfer-key';
  static const String transferRequestAmountRoute = '/transfer-request-amount';
  static const String transferRequestConfirmationRoute =
      '/transfer-request-confirmation';
  static const String transferRequestResponseRoute =
      '/transfer-request-response';
  static const String statementsRoute = '/statements';
  static const String statementDetailsRoute = '/statement-details';
  static const String pixKeyRegistrationRoute = '/pix-key-registration';
  static const String onboardingBankingRoute = '/onboarding-banking';
  static const String accountDetailsRoute = '/account-details';
  static const String pixClaimRoute = '/pix-claim';

  static StatefulWidget taxesList() {
    final routes = BankingRoutes();

    final getTaxesUseCase = GetAllTaxesUseCase(routes: routes);
    final getBankAccountUseCase = GetBankAccountUseCase(routes: routes);
    final reissueTaxesUseCase = ReissueTaxesUseCase(routes: routes);
    final getBankAccountStatusUseCase =
        GetBankAccountStatusUseCase(routes: routes);
    final payBankingTaxesUseCase = PayBankingTaxesUseCase(routes: routes);
    final getYearlyTaxesUseCase = GetPaidYearlyTaxesUseCase(routes: routes);
    final getPaidMontlyTaxesUseCase = GetPaidMontlyTaxesUseCase(routes: routes);
    final getAutomaticPaymentStatusUseCase =
        GetAutomaticPaymentStatusUseCase(routes: routes);
    final setAutomaticPaymentStatusUseCase =
        SetAutomaticPaymentStatusUseCase(routes: routes);

    final viewModel = ListTaxexsViewModel(
      getTaxesUseCase: getTaxesUseCase,
      getBankAccountUseCase: getBankAccountUseCase,
      reissueTaxesUseCase: reissueTaxesUseCase,
      getBankAccountStatusUseCase: getBankAccountStatusUseCase,
      payBankingTaxesUseCase: payBankingTaxesUseCase,
      getYearlyTaxesUseCase: getYearlyTaxesUseCase,
      getPaidMontlyTaxesUseCase: getPaidMontlyTaxesUseCase,
      getAutomaticPaymentStatusUseCase: getAutomaticPaymentStatusUseCase,
      setAutomaticPaymentStatusUseCase: setAutomaticPaymentStatusUseCase,
    );

    return ListTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget payTaxes() {
    final bankingRoutes = BankingRoutes();

    final getPaymentSummaryUseCase =
        GetPaymentSummaryUseCase(routes: bankingRoutes);

    final getBankDetailsUseCase = GetBankAccountUseCase(routes: bankingRoutes);

    final payBankingTaxesUseCase =
        PayBankingTaxesUseCase(routes: bankingRoutes);

    final getBankAccountStatusUseCase =
        GetBankAccountStatusUseCase(routes: bankingRoutes);

    final viewModel = PayTaxesViewModel(
      getPaymentSummaryUseCase: getPaymentSummaryUseCase,
      getBankDetailsUseCase: getBankDetailsUseCase,
      payBankingTaxesUseCase: payBankingTaxesUseCase,
      getBankAccountStatusUseCase: getBankAccountStatusUseCase,
    );

    return PayTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget payTaxesConfirmation(bool isMultiple) {
    final bankingRoutes = BankingRoutes();

    final getPaidPaymentsSummaryUseCase =
        GetPaidPaymentsSummaryUseCase(routes: bankingRoutes);

    final viewModel = PayTaxesConfirmationViewModel(
      getPaidPaymentsSummaryUseCase: getPaidPaymentsSummaryUseCase,
      isMultiple: isMultiple,
    );

    return PayTaxesConfirmationViewController(viewModel: viewModel);
  }

  static StatefulWidget taxDetail(String taxId) {
    final bankingRoutes = BankingRoutes();

    final getTaxesByIdUseCase = GetTaxesByIdUseCase(routes: bankingRoutes);
    final reissueTaxesUseCase = ReissueTaxesUseCase(routes: bankingRoutes);
    final payBankingTaxesUseCase =
        PayBankingTaxesUseCase(routes: bankingRoutes);
    final getBankAccountUseCase = GetBankAccountUseCase(routes: bankingRoutes);
    final confirm2faTaxPaymentUseCase =
        Confirm2faTaxPaymentUseCase(routes: bankingRoutes);
    final getBankAccountStatusUseCase =
        GetBankAccountStatusUseCase(routes: bankingRoutes);

    final viewModel = TaxDetailViewModel(
      taxId: taxId,
      getTaxesByIdUseCase: getTaxesByIdUseCase,
      reissueTaxesUseCase: reissueTaxesUseCase,
      payBankingTaxesUseCase: payBankingTaxesUseCase,
      getBankAccountUseCase: getBankAccountUseCase,
      confirm2faTaxPaymentUseCase: confirm2faTaxPaymentUseCase,
      getBankAccountStatusUseCase: getBankAccountStatusUseCase,
      getAutomaticPaymentStatusUseCase:
          GetAutomaticPaymentStatusUseCase(routes: bankingRoutes),
      updateTaxStatusUseCase: UpdateTaxStatusUseCase(routes: bankingRoutes),
    );

    return TaxDetailViewController(viewModel: viewModel);
  }

  static StatefulWidget transferRequestKey(
      num total, String? pixKey, String documentNumber) {
    final bankingRoutes = BankingRoutes();
    final getPixKeyUseCase = GetPixKeyUseCase(routes: bankingRoutes);
    final getPixKeyInfoUseCase = GetPixKeyInfoUseCase(routes: bankingRoutes);
    final getPixKeyOptionsUseCase =
        GetPixKeyOptionsUseCase(routes: bankingRoutes);
    final getPixKeyIsAuthorizedUseCase =
        GetPixKeyIsAuthorizedUseCase(routes: bankingRoutes);

    final viewModel = TransferRequestKeyViewModel(
      getPixKeyUseCase: getPixKeyUseCase,
      getPixKeyInfoUseCase: getPixKeyInfoUseCase,
      getPixKeyOptionsUseCase: getPixKeyOptionsUseCase,
      getPixKeyIsAuthorizedUseCase: getPixKeyIsAuthorizedUseCase,
      total: total,
      defaultPixKey: pixKey,
      documentNumber: documentNumber,
    );

    return TransferRequestKeyViewController(viewModel: viewModel);
  }

  static StatefulWidget transferRequestAmount() {
    final bankingRoutes = BankingRoutes();
    final taxesRoutes = TaxesRoutes();
    final profileRoutes = ProfileRoutes();

    final getBankDetailsUseCase = GetBankAccountUseCase(routes: bankingRoutes);
    final getBankAccountStatusUseCase =
        GetBankAccountStatusUseCase(routes: bankingRoutes);

    final SaveAutomaticTransferConfig saveAutomaticTransferConfig =
        SaveAutomaticTransferConfigImpl(
      client: AsyncHttpClient(
        type: HttpClientType.accountingService,
      ),
    );

    final GetAutomaticTransferConfig getAutomaticTransferConfig =
        GetAutomaticTransferConfigImpl(
      client: AsyncHttpClient(
        type: HttpClientType.bankingAccounts,
      ),
    );

    final viewModel = TransferRequestAmountViewModel(
      getBankDetailsUseCase: getBankDetailsUseCase,
      getBankAccountStatusUseCase: getBankAccountStatusUseCase,
      getMonthlyBillingUseCase: GetMonthlyBillingUseCase(routes: bankingRoutes),
      taxSimulatorUseCase: TaxSimulatorUseCase(routes: taxesRoutes),
      taxSimulatorWithoutBillingUseCase:
          TaxSimulatorWithoutBillingUseCase(routes: taxesRoutes),
      profileUseCase: ProfileUseCase(routes: profileRoutes),
      saveAutomaticTransferConfig: saveAutomaticTransferConfig,
    );

    return TransferRequestAmountViewController(viewModel: viewModel);
  }

  static StatefulWidget transferRequestConfirmation(
      num value, String pixKey, String documentNumber) {
    final bankingRoutes = BankingRoutes();
    final taxesRoutes = TaxesRoutes();
    final profileRoutes = ProfileRoutes();

    final getPixKeyInfoUseCase = GetPixKeyInfoUseCase(routes: bankingRoutes);
    final transferPixUseCase = TransferPixUseCase(routes: bankingRoutes);
    final confirm2faPixPaymentUseCase =
        Confirm2faPixPaymentUseCase(routes: bankingRoutes);
    final getBankAccountUseCase = GetBankAccountUseCase(routes: bankingRoutes);
    final createOutgoingPixUseCase =
        CreateOutgoingPixUseCase(routes: bankingRoutes);
    final getPixKeyUseCase = GetPixKeyUseCase(routes: bankingRoutes);
    final getTransactionsLimitsUseCase =
        GetTransactionsLimitsUseCase(routes: bankingRoutes);

    final viewModel = TransferRequestConfirmationViewModel(
      inputValue: value,
      getPixKeyInfoUseCase: getPixKeyInfoUseCase,
      documentNumber: documentNumber,
      transferPixUseCase: transferPixUseCase,
      pixKey: pixKey,
      confirm2faPixPaymentUseCase: confirm2faPixPaymentUseCase,
      getBankAccountUseCase: getBankAccountUseCase,
      createOutgoingPixUseCase: createOutgoingPixUseCase,
      getPixKeyUseCase: getPixKeyUseCase,
      getTransactionsLimitsUseCase: getTransactionsLimitsUseCase,
      getBankAccountStatusUseCase:
          GetBankAccountStatusUseCase(routes: bankingRoutes),
      getMonthlyBillingUseCase: GetMonthlyBillingUseCase(routes: bankingRoutes),
      taxSimulatorUseCase: TaxSimulatorUseCase(routes: taxesRoutes),
      profileUseCase: ProfileUseCase(routes: profileRoutes),
    );

    return TransferRequestConfirmationViewController(viewModel: viewModel);
  }

  static StatefulWidget transferRequestResponse(num totalValue) {
    final bankingRoutes = BankingRoutes();

    final getCurrentMonthTaxesUseCase =
        GetCurrentMonthTaxesByStatusUseCase(routes: bankingRoutes);

    final viewModel = TransferRequestResponseViewModel(
      getCurrentMonthTaxesUseCase: getCurrentMonthTaxesUseCase,
      totalValue: totalValue,
    );

    return TransferRequestResponseViewController(viewModel: viewModel);
  }

  static StatefulWidget statements() {
    final bankingRoutes = BankingRoutes();

    final getStatementsUseCase = GetStatementsUseCase(routes: bankingRoutes);

    final viewModel =
        StatementsViewModel(getStatementsUseCase: getStatementsUseCase);

    return StatementsViewController(viewModel: viewModel);
  }

  static StatefulWidget statementDetails(String transactionKey) {
    final bankingRoutes = BankingRoutes();

    final getStatementByTranscationKey =
        GetStatementByTransactionKeyUseCase(routes: bankingRoutes);

    final viewModel = StatementDetailsViewModel(
        transactionKey: transactionKey,
        getStatementByTranscationKey: getStatementByTranscationKey);

    return StatementDetailsViewController(viewModel: viewModel);
  }

  static StatefulWidget pixKeyRegistration(
      num total, String pixKey, String documentNumber) {
    final getProfileUseCase = GetUserProfileUseCase(routes: ProfileRoutes());
    final getPixKeyIsAuthorizedUseCase =
        GetPixKeyIsAuthorizedUseCase(routes: BankingRoutes());

    final viewModel = PixKeyRegistrationViewModel(
      pixKey: pixKey,
      documentNumber: documentNumber,
      getProfileUseCase: getProfileUseCase,
      getPixKeyIsAuthorizedUseCase: getPixKeyIsAuthorizedUseCase,
      total: total,
    );

    return PixKeyRegistrationViewController(viewModel: viewModel);
  }

  static StatefulWidget onboardingBanking() {
    return const OnboardingBankingView();
  }

  static StatefulWidget accountDetails() {
    return const AccountDetailsView();
  }

  static StatefulWidget pixClaim() {
    return const PixClaimView();
  }
}
