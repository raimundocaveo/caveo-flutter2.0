import 'package:flutter/material.dart';

import '../../../support/utils/localize.dart';
import 'wallet_view.dart';

abstract class WalletProtocol extends WalletViewModelProtocol {
  void Function() onTapShareDrive;
}

class WalletViewController<ViewModel extends WalletProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/wallet';

  const WalletViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<WalletViewController> createState() => _WalletViewControllerState();
}

class _WalletViewControllerState extends State<WalletViewController> {
  @override
  void initState() {
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WalletView(viewModel: widget.viewModel);
  }

  _bind() {
    final snackbar = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(Localize.instance.l10n.copied)),
    );

    widget.viewModel.onTapShareDrive = () {
      snackbar;
    };
  }
}
