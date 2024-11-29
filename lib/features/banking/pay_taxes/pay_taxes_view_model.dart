import 'pay_taxes_view_controller.dart';

class PayTaxesViewModel extends PayTaxesProtocol {
  bool _isLoading = false;
  bool _isConfirmingPayment = false;

  PayTaxesViewModel();

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isConfirmingPayment => _isConfirmingPayment;

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setConfirmingPaymentState(bool isConfirmingPayment) {
    _isConfirmingPayment = isConfirmingPayment;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    setLoadingState(true);
    await Future.delayed(const Duration(seconds: 2));
    setLoadingState(false);
  }

  @override
  Future<void> confirmPayment() async {
    setConfirmingPaymentState(true);
    await Future.delayed(const Duration(seconds: 2));
    onTapContinue?.call();
    setConfirmingPaymentState(false);
  }
}
