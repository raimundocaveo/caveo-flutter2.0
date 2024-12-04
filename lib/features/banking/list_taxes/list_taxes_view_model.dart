import '../../taxes/models/overdue_taxes.dart';
import '../../taxes/use_cases/get_overdue_statements_use_case.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;
  bool _isLoading = false;
  bool _isRecalculatingTaxes = false;

  List<OverdueTaxes>? _overdueTaxes = [];

  final GetOverdueTaxesUseCase getOverdueTaxesUseCase;

  ListTaxexsViewModel({
    required this.getOverdueTaxesUseCase,
  });

  @override
  TaxesListEnum get selectedSegment => _selectedSegment;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isRecalculatingTaxes => _isRecalculatingTaxes;

  @override
  List<OverdueTaxes>? get overdueTaxes => _overdueTaxes;

  @override
  void setSelectedSegment(TaxesListEnum value) {
    _selectedSegment = value;
    notifyListeners();
  }

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setIsRecalculatingTaxes(bool isRecalculatingTaxes) {
    _isRecalculatingTaxes = isRecalculatingTaxes;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    setLoadingState(true);
    await Future.delayed(const Duration(seconds: 2));
    setLoadingState(false);
  }

  @override
  Future<void> onPressRecalculatingTaxes() async {
    setIsRecalculatingTaxes(true);
    await Future.delayed(const Duration(seconds: 2));
    setIsRecalculatingTaxes(false);
  }

  @override
  void onPressPayingTaxes() {
    onTapTaxes?.call();
  }

  @override
  void onPressTax() {
    onTapTax?.call();
  }

  void getTaxList() {
    getOverdueTaxesUseCase.execute(
      success: (invoices) {
        _overdueTaxes = invoices['data'] as List<OverdueTaxes>;

        print('Overdue Taxes: $_overdueTaxes');

        notifyListeners();
      },
      failure: (error) {
        print('Error: $error');
      },
    );
  }

  @override
  void loadContent() {
    getTaxList();
  }
}
