import 'package:flutter/widgets.dart';

import '../use_cases/get_paid_payments_summary_use_case.dart';
import 'pay_taxes_confirmation_view_controller.dart';

class PayTaxesConfirmationViewModel extends PayTaxesConfirmationProtocol {
  bool _isLoading = false;
  String _totalPaid = 'R\$ 0,00';

  final GetPaidPaymentsSummaryUseCase getPaidPaymentsSummaryUseCase;

  PayTaxesConfirmationViewModel({
    required this.getPaidPaymentsSummaryUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  String get totalPaid => _totalPaid;

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    getPaidPaymentsSummary();
  }

  @override
  void onTapNext() {
    onTapContinue?.call();
  }

  void getPaidPaymentsSummary() {
    setLoadingState(true);

    getPaidPaymentsSummaryUseCase.execute(
      success: (paymentSummary) {
        _totalPaid = paymentSummary['total'];
      },
      failure: (error) {
        debugPrint('Error: $error');
      },
      onComplete: () => setLoadingState(false),
    );
  }

  @override
  Future<void> loadContent() async {
    getPaidPaymentsSummary();
  }
}
