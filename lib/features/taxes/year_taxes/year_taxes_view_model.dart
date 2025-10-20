import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../models/month_taxes_simple.dart';
import '../components/month_item/month_item_view.dart';
import '../components/month_item/month_item_view_model.dart';
import '../use_cases/get_taxes_by_year_use_case.dart';
import 'year_taxes_view_controller.dart';

class YearTaxesViewModel extends YearTaxesProtocol {
  int _year;
  bool? _isLoading;
  List<MonthTaxesSimple>? _months;

  final GetTaxesByYearUseCaseProtocol getTaxesByYearUseCase;

  YearTaxesViewModel({
    required DateTime year,
    required this.getTaxesByYearUseCase,
  }) : _year = year.year;

  @override
  String get year => _year.toString();

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  List<MonthItemViewModelProtocol> get monthsViewModels {
    final viewModels = _months?.map((month) {
      return MonthItemViewModel(monthTaxes: month);
    }).toList();

    return viewModels ?? [];
  }

  @override
  void didTapBackward() {
    _year -= 1;
    getTaxesByYear();
  }

  @override
  void didTapForward() {
    _year += 1;
    getTaxesByYear();
  }

  @override
  void didTapMonth(MonthTaxesSimple month) {
    final date = DateTime(month.year, month.month);

    onTapMonth?.call(date);
  }

  @override
  void getTaxesByYear() {
    _changeLoadingStatus();
    getTaxesByYearUseCase.execute(
      year: year,
      success: (months) {
        _months = months;
        _changeLoadingStatus();
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao obter impostos do ano $_year: ${error.description}');
        _changeLoadingStatus();
        onFailureGetTaxesByYear?.call(error.description);
      },
    );
  }

  void _changeLoadingStatus() {
    _isLoading = !isLoading;
    notifyListeners();
  }

  @override
  Future<void> onRefresh() async {
    getTaxesByYear();
  }
}
