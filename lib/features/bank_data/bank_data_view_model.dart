import '../../models/bank_data.dart';
import 'bank_data_view_controller.dart';
import 'use_cases/get_bank_data_use_case.dart';
import 'use_cases/save_bank_data_use_case.dart';

class BankDataViewModel extends BankDataProtocol {
  BankData? _bankdata;
  String _accountNumber = '';
  String _agency = '';

  String? _agencyErrorText;
  String? _accountErrorText;
  bool _isLoading = false;
  bool _isChangeData = false;

  final GetBankDataUseCaseProtocol getBankDataUsecase;
  final SaveBankDataUseCaseProtocol saveBankDataUseCase;

  BankDataViewModel({required this.getBankDataUsecase, required this.saveBankDataUseCase});

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isChangeData => _isChangeData;

  @override
  String? get accountNumber => _bankdata?.accountNumber;

  @override
  String? get accountErrorText => _accountErrorText;

  @override
  String? get agencyErrorText => _agencyErrorText;

  @override
  String? get agencyNumber => _bankdata?.agencyNumber;

  @override
  String get bankName => _bankdata?.bankName ?? 'Selecione seu Banco';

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
  void didTapSelectBank() {}

  @override
  void loadContent() {
    _getBank();
  }

  @override
  void didTapSaveBank() {
    _validateFields();
    if (_accountErrorText == null && _agencyErrorText == null) {
      _saveBank();
    }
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

        _accountNumber = bankData.accountNumber;
        _agency = bankData.agencyNumber;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        _changeLoadingStatus(false);
      },
    );
  }

  void _validateFields() {
    _agency.isEmpty ? _agencyErrorText = 'INSIRA A AGÊNCIA' : _agencyErrorText = null;
    _accountNumber.isEmpty ? _accountErrorText = 'INSIRA O NÚMERO DA CONTA' : _accountErrorText = null;
    notifyListeners();
  }

  void _changeDataStatus() {
    _isChangeData = true;
    notifyListeners();
  }

  void _saveBank() {
    final bankData = BankData(
      id: 21,
      accountNumber: _accountNumber,
      agencyNumber: _agency,
      accountType: _bankdata?.accountType,
      bankCode: _bankdata?.bankCode ?? '',
      bankName: _bankdata?.bankName ?? '',
    );
    _changeLoadingStatus(true);
    saveBankDataUseCase.execute(
        bankdata: bankData,
        success: () {
          _getBank();
          onSaveBankData?.call();
        },
        failure: (error) {
          onFailureSaveBankData?.call(error.description);
          _changeLoadingStatus(false);
        });
  }
}
