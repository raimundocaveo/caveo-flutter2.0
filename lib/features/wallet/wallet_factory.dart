import 'package:flutter/widgets.dart';

import 'wallet/wallet_view_controller.dart';
import 'wallet/wallet_view_model.dart';

class WalletFactory {
  static StatefulWidget wallet(String driveUrl) {
    final viewModel = WalletViewModel(drive: driveUrl);

    return WalletViewController(viewModel: viewModel);
  }
}
