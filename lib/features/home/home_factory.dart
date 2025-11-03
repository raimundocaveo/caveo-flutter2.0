import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import '../../api/routes/banking_routes.dart';
import '../../api/routes/notification_routes.dart';
import '../../api/routes/payment_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../../core/domain/entities/user_profile.dart';
import '../../shared/services/storage_service.dart';
import '../../shared/services/v2/async_http_client.dart';
import '../../support/remote_config/remote_config_provider.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import '../../support/utils/session_manager.dart';
import '../auth/services/auth_storage_impl.dart';
import '../banking/use_cases/get_all_taxes_use_case.dart';
import '../banking/use_cases/get_automatic_payment_status_use_case.dart';
import '../banking/use_cases/get_bank_account_status_use_case.dart';
import '../banking/use_cases/get_bank_account_use_case.dart';
import '../banking/use_cases/get_montly_invoices_data_use_case.dart';
import '../banking/use_cases/get_pix_key_use_case.dart';
import '../banking/use_cases/get_user_profile_use_case.dart';
import '../banking/use_cases/send_face_recognition_key_use_case.dart';
import '../digital_certificate/use_cases/validate_digital_certificate_use_case.dart';
import '../invoice/data/repository/current_billing_repository_impl.dart';
import '../notifications/use_cases/get_notifications_count_use_case.dart';
import '../profile/uses_cases/profile_use_case.dart';
import '../taxes/use_cases/get_overdue_statements_use_case.dart';
import 'home/home_view_controller.dart';
import 'home/home_view_model.dart';

class HomeFactory {
  static const String route = '/home';

  static StatefulWidget home(BuildContext context) {
    final routes = ProfileRoutes();
    final bankingRoutes = BankingRoutes();
    final notificationRoutes = NotificationRoutes();
    final paymentRoutes = PaymentRoutes();
    final l10n = Localize.instance.l10n;
    final pageController = PageController();
    final profileAccountUseCase = ProfileUseCase(routes: routes);
    final remoteConfig = RemoteConfigProvider.instance;
    final validateDigitalCertificateUseCase =
        ValidateDigitalCertificateUseCase(remoteConfig);
    final getOverdueTaxesUseCase = GetOverdueTaxesUseCase(
      routes: paymentRoutes,
      remoteConfig: remoteConfig,
    );

    final getBankAccountStatusUseCase =
        GetBankAccountStatusUseCase(routes: bankingRoutes);
    final sendFaceRecognitionKeysUseCase =
        SendFaceRecognitionKeysUseCase(routes: bankingRoutes);
    final getProfileUseCase = GetUserProfileUseCase(routes: routes);
    final getBankAccountUseCase = GetBankAccountUseCase(routes: bankingRoutes);
    final getMontlyInvoicesDatayUseCase =
        GetMontlyInvoicesDatayUseCase(routes: bankingRoutes);
    final getPixKeyUseCase = GetPixKeyUseCase(routes: bankingRoutes);
    final getNotificationsCountUseCase =
        GetNotificationsCountUseCase(routes: notificationRoutes);
    final getTaxes = GetAllTaxesUseCase(routes: bankingRoutes);

    final userProfile = Provider.of<UserProfile>(context, listen: false);

    final viewModel = HomeViewModel(
      l10n: l10n,
      pageController: pageController,
      profileAccountUseCase: profileAccountUseCase,
      validateDigitalCertificateUseCase: validateDigitalCertificateUseCase,
      getOverdueTaxesUseCase: getOverdueTaxesUseCase,
      getBankAccountStatusUseCase: getBankAccountStatusUseCase,
      sendFaceRecognitionKeysUseCase: sendFaceRecognitionKeysUseCase,
      getProfileUseCase: getProfileUseCase,
      getBankAccountUseCase: getBankAccountUseCase,
      getMontlyInvoicesDatayUseCase: getMontlyInvoicesDatayUseCase,
      getPixKeyUseCase: getPixKeyUseCase,
      getNotificationsCountUseCase: getNotificationsCountUseCase,
      getTaxes: getTaxes,
      getAutomaticPaymentStatusUseCase: GetAutomaticPaymentStatusUseCase(
        routes: bankingRoutes,
      ),
      userProfile: userProfile,
      currentBillingRepository: CurrentBillingRepositoryImpl(
        httpClient: AsyncHttpClient(
          type: HttpClientType.accountingService,
          authStorage: AuthStorageImpl(
            StorageService(
              const FlutterSecureStorage(
                aOptions: AndroidOptions(resetOnError: true),
              ),
            ),
            SessionManager.instance,
          ),
        ),
      ),
    );

    return HomeViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }
}
