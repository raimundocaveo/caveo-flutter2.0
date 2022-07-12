import 'package:flutter/widgets.dart';

import 'wallet/wallet_view_controller.dart';
import 'wallet/wallet_view_model.dart';

class WalletFactory {
  static StatefulWidget wallet() {
    final viewModel = WalletViewModel();

    return WalletViewController(viewModel: viewModel);
  }
}
