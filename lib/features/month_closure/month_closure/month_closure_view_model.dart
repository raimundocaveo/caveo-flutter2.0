import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/extensions/double_formatter.dart';
import '../component/expansion_tile/expansion_tile_view.dart';
import '../component/expansion_tile/expansion_tile_view_model.dart';
import '../models/month_closure.dart';
import '../use_cases/get_month_closure_use_case.dart';
import 'month_closure_view_controller.dart';

class MonthClosureViewModel extends MonthClosureProtocol {
  /// Private Properties
  bool? _isLoading;
  MonthClosure? _monthClosure;
  final List<int> _selectedItem = [];

  /// Public Properties
  final Localization l10n;
  final String? enterpriseId;
  final GetMonthClosureUseCaseProtocol getMonthClosureUseCase;

  /// Init
  MonthClosureViewModel({
    this.enterpriseId,
    required this.l10n,
    required this.getMonthClosureUseCase,
  });

  /// MonthlyReportViewModelProtocol - Getters
  @override
  bool get isLoading => _isLoading ?? false;

  @override
  bool get isDisableButton => _selectedItem.isEmpty;

  @override
  String get totalExpenses => _monthClosure?.debit.total.toMoney() ?? ' ';

  @override
  String get totalLiquid => _monthClosure?.availableBalance.toMoney() ?? '_';

  @override
  String get totalRevenue => _monthClosure?.credit.total.toMoney() ?? '';

  @override
  ExpansionTileViewModelProtocol get expansionExpensesViewModel {
    return ExpansionTileViewModel(
      l10n: l10n,
      listOfItems: _monthClosure?.debit.list ?? [],
      isSelected: _selectedItem.contains(1),
    );
  }

  @override
  ExpansionTileViewModelProtocol get expansionRevenueViewModel {
    return ExpansionTileViewModel(
      l10n: l10n,
      listOfItems: _monthClosure?.credit.list ?? [],
      dividends: _monthClosure?.credit.dividends,
      isSelected: _selectedItem.contains(2),
    );
  }

  @override
  String get labelButton {
    if (_selectedItem.contains(1) && _selectedItem.contains(2)) {
      return l10n.payAndReceiveLabel;
    }
    if (_selectedItem.contains(1)) return l10n.payNowLabel;

    if (_selectedItem.contains(2)) return l10n.receiveNowLabel;

    return l10n.selectLabel;
  }

  /// MonthlyReportViewModelProtocol - Functions
  @override
  void didTapPayNow() {
    _selectedItem.join();
    //TODO Marcio implement didTapPayNow next feature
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
        //TODO Implement failure next MR
      },
    );
  }

  @override
  void didSelectOptions(int mode) {
    if (_selectedItem.contains(mode)) {
      _selectedItem.remove(mode);
    } else {
      _selectedItem.add(mode);
    }

    notifyListeners();
  }

  /// Private function
  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
