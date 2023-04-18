import 'dart:io';

import '../../../support/utils/constants.dart';
import 'force_update_view_controller.dart';

class ForceUpdateViewModel extends ForceUpdateProtocol {
  @override
  String didTapUpdate() {
    if (Platform.isAndroid) return Constants.playStore;

    return Constants.appStore;
  }
}
