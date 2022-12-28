import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/double_formatter.dart';
import '../models/extract.dart';
import '../uses_case/extract_use_case.dart';
import 'extract_view_controller.dart';

class ExtractViewModel extends ExtractProtocol {
  bool _isVisible = false;
  bool _isLoading = true;
  String expenses = 'expenses';
  Extract _extract = Extract.initialValue();

  final BankDataUseCaseProtocol useCase;

  ExtractViewModel({required this.useCase});

  @override
  bool get isVisible => _isVisible;

  @override
  void setVisible() {
    _isVisible = !_isVisible;
    notifyListeners();
  }

  @override
  bool get isLoading => _isLoading;

  @override
  String get bank => _extract.codeBank;

  @override
  String get account => _extract.account;

  @override
  String get agency => _extract.agency;

  @override
  bool get isListEmpty => _extract.transactions.isEmpty;

  @override
  int get lengthList => _extract.transactions.length;

  @override
  String get balance => _extract.availableBalance.toMoney();

  @override
  bool isExpenses(int index) {
    if (_extract.transactions[index].type == expenses) return true;

    return false;
  }

  @override
  String description(int index) => _extract.transactions[index].title;

  @override
  String price(int index) {
    final value = _extract.transactions[index].value.toMoney();

    if (_extract.transactions[index].type != expenses) {
      return '+$value';
    }
    return value;
  }

  @override
  void getBankExtract() {
    _changeLoadingStatus(true);
    useCase.execute(
      success: (extract) {
        _extract = extract;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetExtract?.call(error.description);
      },
    );
  }

  @override
  String formateDate(int index) {
    final dateFormat = _extract.transactions[index].date.split('/');

    final day = dateFormat[0];
    final year = dateFormat[2];
    final month = dateFormat[1];

    return DateFormatUtils.dMMMY('$year-$month-$day')?.toUpperCase() ?? '';
  }

  /// Private function
  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
