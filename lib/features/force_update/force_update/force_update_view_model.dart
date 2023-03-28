import 'dart:io';

import '../../../support/utils/constants.dart';
import 'force_update_view_controller.dart';

class ForceUpdateViewModel extends ForceUpdateProtocol {
  @override
  void didTapUpdate() {
    onTapUpdate?.call(_url);
  }

  String get _url {
    if (Platform.isAndroid) return Constants.playStore;

    return Constants.appStore;
  }
}
