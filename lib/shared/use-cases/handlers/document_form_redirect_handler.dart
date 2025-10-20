import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'abstract_redirect_handler.dart';
import 'redirect_handler.dart';

final class DocumentFormRedirectHandler extends AbstractRedirectHandler
    implements RedirectHandler {
  @override
  Future<void> handle(Myself? data) async {
    if (data == null) {
      return await super.handle(data);
    }

    if (data.documentsCollected != true) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
          '/onboarding', (route) => false,
          arguments: data);
      return; // Don't call super.handle() after redirecting
    }

    await super.handle(data);
  }
}
