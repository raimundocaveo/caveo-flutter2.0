import 'package:flutter/foundation.dart';

import '../../../support/utils/constants.dart';
import 'wallet_view_controller.dart';

class WalletViewModel extends WalletProtocol {
  String driveLink;

  WalletViewModel({@required String drive}) : driveLink = drive;

  @override
  String get driveUrl => driveLink ?? Constants.urlDrive;
}
