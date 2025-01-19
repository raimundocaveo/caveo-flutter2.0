import 'package:dio/dio.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../support/extensions/double_formatter.dart';
import '../banking/use_cases/get_bank_account_use_case.dart';
import '../banking/use_cases/get_transactions_limits_use_case.dart';
import 'bank_data_view_controller.dart';

class BankDataViewModel extends BankDataProtocol {
  final Localization l10n;
  final GetBankAccountUseCase getBankDetailsUseCase;
  final GetTransactionsLimitsUseCase getTransactionsLimitsUseCase;

  BankDataViewModel({
    required this.l10n,
    required this.getBankDetailsUseCase,
    required this.getTransactionsLimitsUseCase,
  });

  bool _isLoading = false;

  @override
  bool get isLoading => _isLoading;

  String _pixKey = 'N/A';

  @override
  String get pixKey => _pixKey;

  String _agency = 'N/A';

  @override
  String get agency => _agency;

  String _account = 'N/A';

  @override
  String get account => _account;

  String _accountDigit = 'N/A';

  @override
  String get accountDigit => _accountDigit;

  String _sameOwnershipDayLimit = 'N/A';

  @override
  String get sameOwnershipDayLimit => _sameOwnershipDayLimit;

  String _thirdPartyDayLimit = 'N/A';

  @override
  String get thirdPartyDayLimit => _thirdPartyDayLimit;

  String _sameOwnershipNightLimit = 'N/A';

  @override
  String get sameOwnershipNightLimit => _sameOwnershipNightLimit;

  String _thirdPartyNightLimit = 'N/A';

  @override
  String get thirdPartyNightLimit => _thirdPartyNightLimit;

  void setLoadingState (bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    try {
      await getBankAccount();
      await getTransactionsLimits();
    } on DioException catch (exception, stackTrace) {
      onFailureGetBankData?.call('Ops! Algo deu errado. Tente novamente mais tarde.');
      await Sentry.captureException(exception, stackTrace: stackTrace);
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> getBankAccount() async {
    final response = await getBankDetailsUseCase.execute();
    _agency = response?.accountBranch ?? 'N/A';
    _account = response?.accountNumber ?? 'N/A';
    _accountDigit = response?.accountDigit ?? 'N/A';
    _pixKey = response?.accountPixKey ?? 'N/A';
  }

  Future<void> getTransactionsLimits() async {
    final response = await getTransactionsLimitsUseCase.execute();
    _sameOwnershipDayLimit = response.selfDailyAmountLimit?.toMoney() ?? 'N/A';
    _thirdPartyDayLimit = response.dailyAmountLimit?.toMoney() ?? 'N/A';
    _sameOwnershipNightLimit = response.selfNightlyAmountLimit?.toMoney() ?? 'N/A';
    _thirdPartyNightLimit = response.nightlyAmountLimit?.toMoney() ?? 'N/A';
  }
}
