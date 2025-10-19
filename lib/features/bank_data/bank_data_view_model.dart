import 'package:dio/dio.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../core/domain/entities/logger_metadata.dart';
import '../../shared/services/logger/logger_service.dart';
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

  String _bankName = 'N/A';

  @override
  String get bankName => _bankName;

  String _thirdPartyOwnershipDayLimit = 'N/A';

  @override
  String get thirdPartyOwnershipDayLimit => _thirdPartyOwnershipDayLimit;

  String _thirdPartyOwnershipDayLimitAvailable = 'N/A';

  @override
  String get thirdPartyOwnershipDayLimitAvailable =>
      _thirdPartyOwnershipDayLimitAvailable;

  String _thirdPartyOwnershipNightLimit = 'N/A';

  @override
  String get thirdPartyOwnershipNightLimit => _thirdPartyOwnershipNightLimit;

  String _thirdPartyOwnershipNightLimitAvailable = 'N/A';

  @override
  String get thirdPartyOwnershipNightLimitAvailable =>
      _thirdPartyOwnershipNightLimitAvailable;

  void setLoadingState(bool isLoading) {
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
      onFailureGetBankData
          ?.call('Ops! Algo deu errado. Tente novamente mais tarde.');

      LoggerService.error(
        'Erro ao carregar dados bancários',
        error: exception,
        metadata: LoggerMetadata(
          resource: 'BankDataViewModel',
          additionalData: {
            'action': 'load_content',
          },
          response: {
            'error_message': exception.response?.data?['message'] ??
                'Erro ao carregar dados bancários',
            'status_code': exception.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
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
    _bankName = '329 - QI SCD S.A.';
  }

  Future<void> getTransactionsLimits() async {
    final response = await getTransactionsLimitsUseCase.execute();
    _thirdPartyOwnershipDayLimit =
        response.dailyAmountLimit?.toMoney() ?? 'N/A';
    _thirdPartyOwnershipNightLimit =
        response.nightlyAmountLimit?.toMoney() ?? 'N/A';
    _thirdPartyOwnershipDayLimitAvailable =
        ((response.dailyAmountLimit ?? 0) - (response.dailyAmountUsed ?? 0))
            .toMoney();
    _thirdPartyOwnershipNightLimitAvailable =
        ((response.nightlyAmountLimit ?? 0) - (response.nightlyAmountUsed ?? 0))
            .toMoney();
  }

  @override
  void didTapCopyToClipboard(String text) {
    onCopyToClipboard?.call(text);
  }
}
