import 'transfer_request_confirmation_view_controller.dart';

class TransferRequestConfirmationViewModel
    extends TransferRequestConfirmationProtocol {
  @override
  void onTapNext() {
    didTapNext?.call();
  }
}
