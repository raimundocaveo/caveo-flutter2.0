import '../../../api/routes/banking_routes.dart';
import '../../../features/banking/banking_factory.dart';
import '../../../features/banking/use_cases/get_bank_account_status_use_case.dart';

import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'abstract_redirect_handler.dart';
import 'redirect_handler.dart';

final class OnboardingBankingRedirectHandler extends AbstractRedirectHandler
    implements RedirectHandler {
  bool _isPendingVerification(BankAccountStatusEnum bankAccountStatus) {
    return bankAccountStatus == BankAccountStatusEnum.pendingFaceRecognition ||
        bankAccountStatus == BankAccountStatusEnum.pendingContractSign;
  }

  @override
  Future<void> handle(Myself? data) async {
    try {
      final bankAccountStatus = await GetBankAccountStatusUseCase(
        routes: BankingRoutes(),
      ).getBankAccountStatus();

      final remoteConfig = RemoteConfigProvider.instance;

      final isFeatureEnabled = remoteConfig.getBoolean(
        RemoteConfigValues.welcomeScreenBanking.valueKey,
      );

      if (!_isPendingVerification(bankAccountStatus) || !isFeatureEnabled) {
        await MobileRouter.navigatorKey.currentState?.pushReplacementNamed(
          '/home',
        );

        return;
      }

      if (_isPendingVerification(bankAccountStatus)) {
        await MobileRouter.navigatorKey.currentState?.pushReplacementNamed(
          BankingFactory.onboardingBankingRoute,
        );

        return;
      }

      await super.handle(data);
    } on Exception {
      await super.handle(data);
    }
  }
}
