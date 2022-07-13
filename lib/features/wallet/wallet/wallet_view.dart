import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../shared/utils/app_text_styles.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/utils/constants.dart';

abstract class WalletViewModelProtocol {
  String get _driveUrl;
}

class WalletView<ViewModel extends WalletViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const WalletView({Key key, @required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Documentos',
          style: TextStyles.appbarText,
        ),
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      body: const WebView(
        initialUrl: Constants.urlDrive,
        javascriptMode: JavascriptMode.unrestricted,
      ),
    );
  }
}
