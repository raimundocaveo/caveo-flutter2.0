import 'taxes_details_confirmation_view_controller.dart';

class TaxDetailViewModel extends TaxDetailProtocol {
  @override
  bool isLoading = false;

  @override
  String amount = 'R\$ 350,00';

  @override
  String issuer = 'INSS/2023';

  @override
  String dueDate = '17/12/2023';

  @override
  String barcode = '23793.38128 60041.981444 48000 609205 1 84140000184832';

  @override
  Future<void> reloadData() async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    isLoading = false;
    notifyListeners();
  }

  @override
  void onTapNext() {}

  @override
  void copyBarcodeToClipboard() {}
}
