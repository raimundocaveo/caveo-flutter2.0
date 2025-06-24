import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'redirect_handler.dart';

base class AbstractRedirectHandler implements RedirectHandler {
  RedirectHandler? _next;

  @override
  Future<void> handle(Myself? data) async {
    if (_next != null) {
      await _next!.handle(data);
    }

    await MobileRouter.navigatorKey.currentState
        ?.pushNamedAndRemoveUntil('/home', (route) => false, arguments: data);
  }

  @override
  RedirectHandler setNext(RedirectHandler next) {
    _next = next;

    return next;
  }
}
