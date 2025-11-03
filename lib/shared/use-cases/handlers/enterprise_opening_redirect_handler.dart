import '../../../features/menu/registration_steps/registration_steps_view_controller.dart';

import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'abstract_redirect_handler.dart';
import 'redirect_handler.dart';

final class EnterpriseOpeningRedirectHandler extends AbstractRedirectHandler
    implements RedirectHandler {
  final regularizedEnterprise = 6;

  @override
  Future<void> handle(Myself? data) async {
    if (data == null) return super.handle(data);

    if (data.cadastralStatus != regularizedEnterprise) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
          RegistrationStepsViewController.route, (route) => false);
      return; // Don't call super.handle() after redirecting
    }

    return super.handle(data);
  }
}
