import 'package:flutter/foundation.dart';
import 'package:social_share/social_share.dart';
import 'package:webview_flutter/src/webview.dart';

import 'wallet_view_controller.dart';

class WalletViewModel extends WalletProtocol {
  String driveLink;
  WebViewController _webViewController;

  WalletViewModel({@required this.driveLink});

  @override
  String get driveUrl => driveLink;

  @override
  WebViewController get webViewController => _webViewController;

  @override
  void updateWebViewController(WebViewController controller) {
    _webViewController = controller;
  }

  @override
  void shareLinkDrive(String text) {
    SocialShare.shareOptions(text);
  }
}
