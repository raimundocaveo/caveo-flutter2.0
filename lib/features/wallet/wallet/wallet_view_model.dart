import 'package:flutter/foundation.dart';

import '../../../support/utils/constants.dart';
import 'wallet_view_controller.dart';

class WalletViewModel extends WalletProtocol {
  String _driveUrl;

  WalletViewModel({@required String drive}) : _driveUrl = drive;

  @override
  String get driveUrl => _driveUrl ?? Constants.urlDrive;
}
