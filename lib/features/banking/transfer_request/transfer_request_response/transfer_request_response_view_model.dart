import 'package:flutter/widgets.dart';

import '../../../../models/tax.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../taxes/use_cases/get_current_month_taxes_by_status_use_case.dart';
import 'transfer_request_response_view_controller.dart';

class TransferRequestResponseViewModel extends TransferRequestResponseProtocol {
  bool _isLoading = false;
  bool _hasPendingInvoices = false;

  late final num totalValue;

  final GetCurrentMonthTaxesByStatusUseCase getCurrentMonthTaxesUseCase;

  TransferRequestResponseViewModel({
    required this.getCurrentMonthTaxesUseCase,
    required this.totalValue,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasPendingInvoices => _hasPendingInvoices;

  @override
  String get formattedTotalValue => totalValue.toDouble().toMoney();

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void onTapNext() {
    didTapNext?.call();
  }

  @override
  void onTapViewInvoices() {
    didTapViewInvoices?.call();
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    getCurrentMonthTaxesUseCase.execute(
      status: TaxStatus.pending,
      success: (response) {
        debugPrint('response: $response');

        _hasPendingInvoices = response['data'].isNotEmpty;

        setLoadingState(false);
      },
      failure: (error) {
        debugPrint('Error: $error');
        setLoadingState(false);
      },
    );
  }

  @override
  Future<void> reloadData() async {
    await loadContent();
  }
}
