import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'abstract_redirect_handler.dart';
import 'redirect_handler.dart';

final class FaceRecognitionRedirectHandler extends AbstractRedirectHandler
    implements RedirectHandler {
  @override
  Future<void> handle(Myself? data) async {
    if (data == null) return await super.handle(data);

    if (data.isFaceRecognitionRequired == false) {
      return await super.handle(data);
    }

    await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
      '/face_recognition',
      (route) => false,
      arguments: data,
    );

    return await super.handle(data);
  }
}
