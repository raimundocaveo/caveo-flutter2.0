import 'list_taxes_view.dart';
import 'list_taxes_view_controller.dart';

class ListTaxexsViewModel extends ListTaxesProtocol {
  TaxesListEnum _selectedSegment = TaxesListEnum.mesAtual;
  bool _isLoading = false; // Loading state variable

  @override
  TaxesListEnum get selectedSegment => _selectedSegment;

  // Getter for loading state
  bool get isLoading => _isLoading;

  @override
  void setSelectedSegment(TaxesListEnum value) {
    _selectedSegment = value;
    notifyListeners();
  }

  // Method to toggle loading state
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    setLoadingState(true); // Set loading state to true
    await Future.delayed(const Duration(seconds: 2)); // Simulate a delay
    setLoadingState(false); // Set loading state to false
  }

  ListTaxexsViewModel();
}
