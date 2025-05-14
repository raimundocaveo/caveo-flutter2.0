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

    if (!data.documentsCollected!) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
          '/document_send', (route) => false,
          arguments: data);
    }

    await super.handle(data);
  }
}
