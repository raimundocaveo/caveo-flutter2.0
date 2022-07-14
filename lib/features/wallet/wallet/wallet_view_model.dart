import 'package:flutter/foundation.dart';

import 'wallet_view_controller.dart';

class WalletViewModel extends WalletProtocol {
  String driveLink;

  WalletViewModel({@required this.driveLink});

  @override
  String get driveUrl => driveLink;
}
