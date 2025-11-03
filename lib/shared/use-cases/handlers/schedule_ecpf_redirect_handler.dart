import '../../../features/scheduling/di/scheduling_factory.dart';

import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'abstract_redirect_handler.dart';
import 'redirect_handler.dart';

final class ScheduleECPFRedirectHandler extends AbstractRedirectHandler
    implements RedirectHandler {
  @override
  Future<void> handle(Myself? data) async {
    if (data == null) return super.handle(data);

    if (data.hasScheduling != true) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
        SchedulingFactory.schedulingHomeRoute,
        (route) => false,
      );

      return;
    }

    return super.handle(data);
  }
}
