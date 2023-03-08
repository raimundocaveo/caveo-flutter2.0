import 'send_document_view_controller.dart';

class SendDocumentViewModel extends SendDocumentProtocol {
  bool _isLoading = false;

  @override
  void didTapAddDocument() {}

  @override
  bool get isLoading => _isLoading;

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
