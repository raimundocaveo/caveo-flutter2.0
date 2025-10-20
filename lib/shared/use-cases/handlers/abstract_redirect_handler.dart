import '../../../support/utils/mobile_router.dart';
import '../../../support/utils/session_manager.dart';
import '../../models/myself_model.dart';
import 'redirect_handler.dart';

base class AbstractRedirectHandler implements RedirectHandler {
  RedirectHandler? _next;

  @override
  Future<void> handle(Myself? data) async {
    final hasSession = SessionManager.instance.hasSession;

    if (!hasSession) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
        '/login',
        (route) => false,
      );

      return;
    }

    if (_next != null) {
      await _next!.handle(data);

      return;
    }

    await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
      '/home',
      (route) => false,
      arguments: data,
    );
  }

  @override
  RedirectHandler setNext(RedirectHandler next) {
    _next = next;

    return next;
  }
}
