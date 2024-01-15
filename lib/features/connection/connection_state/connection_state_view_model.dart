import 'connection_state_view_controller.dart';

class ConnectionStateViewModel extends ConnectionStateProtocol {
  @override
  void didTapTryAgain() {
    goToSplashScreen?.call();
  }
}
