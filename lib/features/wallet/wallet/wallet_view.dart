import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class WalletViewModelProtocol {
  String get driveUrl;
  WebViewController get webViewController;

  void shareLinkDrive();
  void updateWebViewController(WebViewController controller);
}

class WalletView<ViewModel extends WalletViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const WalletView({Key key, @required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => viewModel.shareLinkDrive(),
            icon: const Icon(Icons.share),
          )
        ],
        title: Text(
          l10n.files,
          style: ApplicationTypography.appbarText,
        ),
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      body: WebView(
        initialUrl: viewModel.driveUrl,
        javascriptMode: JavascriptMode.unrestricted,
        onWebViewCreated: viewModel.updateWebViewController,
        onProgress: (_) {
          viewModel.webViewController.runJavascript(Constants.removeDriveHeaderScript);
        },
      ),
    );
  }
}
