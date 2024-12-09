import 'transfer_request_response_view_controller.dart';

class TransferRequestResponseViewModel extends TransferRequestResponseProtocol {
  @override
  void onTapNext() {
    didTapNext?.call();
  }
}
