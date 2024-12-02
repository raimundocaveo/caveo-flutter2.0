import '../../../models/tax.dart';
import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;
  bool _isLoading = false;
  bool _isRecalculatingTaxes = false;

  List<Tax>? overdueTaxes = [];

  ListTaxexsViewModel();

  @override
  TaxesListEnum get selectedSegment => _selectedSegment;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isRecalculatingTaxes => _isRecalculatingTaxes;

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
}
