import 'select_bank_view_controller.dart';

class SelectBankViewModel extends SelectBankProtocol {
  final bool _isLoading = false;

  @override
  void filterBank(String bankName) {}

  @override
  bool get isLoading => _isLoading;

  @override
  void loadContent() {
    // TODO: implement loadContent
  }
}
