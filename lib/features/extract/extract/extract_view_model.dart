import '../../../support/extensions/double_formatter.dart';
import '../componets/sliver_extract_list/sliver_extract_list_view.dart';
import '../componets/sliver_extract_list/sliver_extract_list_view_model.dart';
import '../models/extract.dart';
import '../uses_case/extract_use_case.dart';
import 'extract_view_controller.dart';

class ExtractViewModel extends ExtractProtocol {
  bool _isVisible = false;
  bool _isLoading = true;
  Extract _extract = Extract.initialValue();

  final BankDataUseCaseProtocol useCase;

  ExtractViewModel({required this.useCase});

  @override
  bool get isVisible => _isVisible;

  @override
  bool get isLoading => _isLoading;

  @override
  String get bank => _extract.codeBank;

  @override
  String get account => _extract.account;

  @override
  String get agency => _extract.agency;

  @override
  bool get isListTransactionEmpty => _extract.transactions.isEmpty;

  @override
  bool get isEmptyProcessingList => _extract.processing.isEmpty;

  @override
  String get balance => _extract.availableBalance.toMoney();

  @override
  SliverExtractListViewModelProtocol get closeTrasaction {
    return SliverExtractListViewModel(transactions: _extract.processing);
  }

  @override
  SliverExtractListViewModelProtocol get openTrasaction {
    return SliverExtractListViewModel(transactions: _extract.transactions);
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
  void setVisible() {
    _isVisible = !_isVisible;
    notifyListeners();
  }

  /// Private function
  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
