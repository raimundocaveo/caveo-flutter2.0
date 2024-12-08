import 'package:flutter/widgets.dart';

import '../../../support/extensions/double_formatter.dart';
import '../../taxes/use_cases/get_taxes_by_id_use_case.dart';
import 'taxes_details_confirmation_view_controller.dart';

class TaxDetailViewModel extends TaxDetailProtocol {
  late final String _taxId;

  GetTaxesByIdUseCase getTaxesByIdUseCase;

  bool _isLoading = false;

  @override
  bool get isLoading => _isLoading;

  @override
  String amount = 'R\$ 00,00';

  @override
  String issuer = '';

  @override
  String dueDate = '';

  @override
  String barcode = '';

  TaxDetailViewModel(this._taxId, this.getTaxesByIdUseCase);

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
  }

  @override
  void onTapNext() {}

  @override
  void copyBarcodeToClipboard() {}

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    getTaxesByIdUseCase.execute(
      id: _taxId,
      success: (tax) => {
        amount = tax.value.toMoney(),
        issuer = tax.issuer,
        dueDate = tax.deadline,
        barcode = tax.billCode,
      },
      failure: (error) => {
        debugPrint('Error: $error'),
      },
      onComplete: () {
        setLoadingState(false);
      },
    );
  }
}
