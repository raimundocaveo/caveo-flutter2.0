import 'package:flutter/material.dart';

import '../../../shared/utils/loading_notifier.dart';
import '../use_cases/get_bank_account_status_use_case.dart';

class OnboardingBankingViewModel extends ChangeNotifier {
  OnboardingBankingViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  BankAccountStatusEnum bankingAccountStatus = BankAccountStatusEnum.notFound;
}
