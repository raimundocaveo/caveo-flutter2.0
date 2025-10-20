import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../models/transaction.dart';
import '../../../support/extensions/double_formatter.dart';
import '../models/extract.dart';
import '../uses_case/extract_use_case.dart';
import 'extract_view_controller.dart';

class ExtractViewModel extends ExtractProtocol {
  bool _isLoading = true;
  Extract _extract = Extract.initialValue();

  bool _isVisible = true;

  final BankDataUseCaseProtocol useCase;

  ExtractViewModel({required this.useCase});

  @override
  bool get isLoading => _isLoading;

  @override
  String get bank => _extract.codeBank;

  @override
  String get account => _extract.account;

  @override
  String get agency => _extract.agency;

  @override
  String get balance => _extract.availableBalance.toMoney();

  @override
  List<Transaction> get transactions => _extract.transactions;

  @override
  bool get isVisible => _isVisible;

  @override
  void getBankExtract() {
    _changeLoadingStatus(true);
    useCase.execute(
      success: (extract) {
        _extract = extract;
        _changeLoadingStatus(false);
      },
      failure: (error) async {
        await Sentry.captureMessage('Erro ao buscar extrato: ${error.description}');
        onFailureGetExtract?.call(error.description);
      },
    );
  }

  /// Private function
  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void onTap() {
    _isVisible = !_isVisible;
    notifyListeners();
  }
}
