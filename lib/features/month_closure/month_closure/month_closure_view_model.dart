import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/extensions/double_formatter.dart';
import '../component/expansion_tile/expansion_tile_view.dart';
import '../component/expansion_tile/expansion_tile_view_model.dart';
import '../models/month_closure.dart';
import '../use_cases/get_month_closure_use_case.dart';
import '../use_cases/pay_taxes_use_case.dart';
import 'month_closure_view_controller.dart';

class MonthClosureViewModel extends MonthClosureProtocol {
  /// Private Properties
  bool? _isLoading;
  bool? _isLoadingButton;
  int _paymentAttempts = 0;
  MonthClosure? _monthClosure;

  /// Public Properties
  final Localization l10n;
  final String? enterpriseId;
  final PayTaxesUseCaseProtocol payTaxesUseCase;
  final GetMonthClosureUseCaseProtocol getMonthClosureUseCase;

  /// Init
  MonthClosureViewModel({
    this.enterpriseId,
    required this.l10n,
    required this.payTaxesUseCase,
    required this.getMonthClosureUseCase,
  });

  /// MonthlyReportViewModelProtocol - Getters
  @override
  bool get isLoading => _isLoading ?? false;

  @override
  bool get isLoadingButton => _isLoadingButton ?? false;

  @override
  String get totalExpenses => '-${_monthClosure?.debit.total.toMoney()}';

  @override
  String get totalLiquid => _monthClosure?.availableBalance.toMoney() ?? '_';

  @override
  String get totalRevenue => _monthClosure?.credit.total.toMoney() ?? '';

  @override
  ExpansionTileViewModelProtocol get expansionExpensesViewModel {
    return ExpansionTileViewModel(
      l10n: l10n,
      listOfItems: _monthClosure?.debit.list ?? [],
    );
  }

  @override
  ExpansionTileViewModelProtocol get expansionRevenueViewModel {
    return ExpansionTileViewModel(
      l10n: l10n,
      listOfItems: _monthClosure?.credit.list ?? [],
      dividends: _monthClosure?.credit.dividends,
    );
  }

  /// MonthlyReportViewModelProtocol - Functions
  @override
  void didTapPayNow() {
    _setLoadingButton(true);
    _paymentAttempts += 1;

    Future.delayed(const Duration(seconds: 15), () {
      onTapPayNow?.call(enterpriseId ?? '');
      _setLoadingButton(false);
    });

    if (_paymentAttempts == 1) {
      payTaxesUseCase.execute(
        id: enterpriseId ?? '',
        success: (message) {
          onSuccessPayTaxes?.call(message);
        },
        failure: (error) {
          _setLoadingButton(false);
          onFailurePayTaxes?.call(error.description);
        },
      );
    }
  }

  @override
  void getMonthClosure() {
    _changeLoadingStatus(true);

    getMonthClosureUseCase.execute(
      id: enterpriseId ?? '',
      success: (monthClosure) {
        _monthClosure = monthClosure;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetMonthClosure?.call(error.description);
      },
    );
  }

  /// Private function
  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _setLoadingButton(bool isLoading) {
    _isLoadingButton = isLoading;
    notifyListeners();
  }
}
