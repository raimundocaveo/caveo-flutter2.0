import 'pay_taxes_confirmation_view_controller.dart';

class PayTaxesConfirmationViewModel extends PayTaxesConfirmationProtocol {
  bool _isLoading = false;

  PayTaxesConfirmationViewModel();

  @override
  bool get isLoading => _isLoading;

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    setLoadingState(true);
    await Future.delayed(const Duration(seconds: 2));
    setLoadingState(false);
  }

  @override
  void onTapNext() {
    onTapContinue?.call();
  }
}
