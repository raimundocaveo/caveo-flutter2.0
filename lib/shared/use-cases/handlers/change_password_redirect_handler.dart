import '../../../features/auth/services/auth_storage.dart';

import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'abstract_redirect_handler.dart';
import 'redirect_handler.dart';

final class ChangePasswordRedirectHandler extends AbstractRedirectHandler
    implements RedirectHandler {
  final AuthStorage _authStorage;

  ChangePasswordRedirectHandler(this._authStorage);

  @override
  Future<void> handle(Myself? data) async {
    final storage = await _authStorage.getUser();

    final resetPassword = storage.getOrNull()?.resetPassword;

    if (resetPassword == null) {
      return await super.handle(data);
    }

    if (resetPassword) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
          '/change_password', (route) => false,
          arguments: data);
    }

    await super.handle(data);
  }
}
