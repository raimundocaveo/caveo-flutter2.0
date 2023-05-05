import 'dart:io';

import '../../../support/utils/constants.dart';
import 'force_update_view_controller.dart';

class ForceUpdateViewModel extends ForceUpdateProtocol {
  @override
  void didTapUpdate() {
    if (Platform.isAndroid) return onTapUpdate?.call(Constants.playStore);

    onTapUpdate?.call(Constants.appStore);
  }
}
