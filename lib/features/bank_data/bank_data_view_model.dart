import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../models/agency_bank.dart';
import '../../models/bank_data.dart';
import '../../support/extensions/general_extensions.dart';
import 'bank_data_view_controller.dart';
import 'use_cases/get_bank_data_use_case.dart';
import 'use_cases/save_bank_data_use_case.dart';
import 'use_cases/update_bank_data_use_case.dart';

class BankDataViewModel extends BankDataProtocol {
  BankData? _bankdata;
  String _accountNumber = '';
  String _agency = '';
  String _bankName = '';
  String _bankCode = '';

  String? _agencyErrorText;
  String? _accountErrorText;
  bool _isLoading = false;
  bool _hasChangeData = false;
  bool _hasBankError = false;

  final Localization l10n;
  final GetBankDataUseCaseProtocol getBankDataUsecase;
  final SaveBankDataUseCaseProtocol saveBankDataUsecase;
  final UpdateBankDataUseCaseProtocol updateBankDataUsecase;

  BankDataViewModel({
    required this.l10n,
    required this.getBankDataUsecase,
    required this.saveBankDataUsecase,
    required this.updateBankDataUsecase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isChangeData => _hasChangeData;

  @override
  bool get bankError => _hasBankError;

  @override
  String? get accountNumber => _bankdata?.accountNumber;

  @override
  String get registerOrUpdate =>
      _bankdata?.id == null ? l10n.bankDataRegisterInputTitle : l10n.bankDataUpdateInputTitle;

  @override
  String? get accountErrorText => _accountErrorText;

  @override
  String? get agencyErrorText => _agencyErrorText;

  @override
  String? get agencyNumber => _bankdata?.agencyNumber;

  @override
  String get bankName => _bankName.isEmpty ? l10n.bankDataSelectBankInputTitle : _bankName;

  @override
  void updateAccountNumber(String accountNumber) {
    _accountNumber = accountNumber;
    _changeDataStatus();
  }

  @override
  void updateAgency(String agency) {
    _agency = agency;
    _changeDataStatus();
  }

  @override
  void didTapSelectBank() {
    onTapSelectBank?.call();
  }

  @override
  void loadContent() {
    _getBank();
  }

  @override
  void didTapSaveBank() {
    _validateFields();
    if (_accountErrorText.isNull() && _agencyErrorText.isNull() && _bankdata?.id == null && _hasBankError.isFalse()) {
      _saveBankData();
    } else if (accountErrorText.isNull() && _agencyErrorText.isNull() && _hasBankError.isFalse()) {
      _updateDataBank();
    }
  }

  @override
  void updateAgencyBank(AgencyBank? agencyBank) {
    _bankName = agencyBank?.name ?? '';
    _bankCode = agencyBank?.code ?? '';
    _hasChangeData = true;
    notifyListeners();
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _getBank() {
    _changeLoadingStatus(true);
    getBankDataUsecase.execute(
      success: (bankData) {
        _bankdata = bankData;
        _bankCode = bankData.bankCode;
        _bankName = bankData.bankName;
        _accountNumber = bankData.accountNumber;
        _agency = bankData.agencyNumber;
      },
      onComplete: () => _changeLoadingStatus(false),
    );
  }

  void _validateFields() {
    _agencyErrorText = _agency.isEmpty ? l10n.bankDataAgencyNumberInputError : _agencyErrorText = null;
    _accountErrorText = _accountNumber.isEmpty ? l10n.bankDataAccountNumberInputError : _accountErrorText = null;
    _hasBankError = _bankName.isEmpty ? true : false;
    notifyListeners();
  }

  void _changeDataStatus() {
    _hasChangeData = true;
    notifyListeners();
  }

  void _saveBankData() {
    final bankData = BankData(
      accountNumber: _accountNumber,
      agencyNumber: _agency,
      bankCode: _bankCode,
      bankName: _bankName,
      accountType: _bankdata?.accountType ?? '',
    );
    _changeLoadingStatus(true);
    saveBankDataUsecase.execute(
      bankdata: bankData,
      success: () {
        _getBank();
        _hasChangeData = false;
        onSaveBankData?.call();
      },
      failure: (error) {
        onFailureBankData?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  void _updateDataBank() {
    final bankData = BankData(
      id: _bankdata?.id ?? -1,
      accountNumber: _accountNumber,
      agencyNumber: _agency,
      bankCode: _bankCode,
      bankName: _bankName,
      accountType: _bankdata?.accountType,
    );
    _changeLoadingStatus(true);
    updateBankDataUsecase.execute(
      id: bankData.id ?? -1,
      bankData: bankData,
      success: () {
        _getBank();
        _hasChangeData = false;
        onSaveBankData?.call();
      },
      failure: (error) {
        onFailureBankData?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }
}
