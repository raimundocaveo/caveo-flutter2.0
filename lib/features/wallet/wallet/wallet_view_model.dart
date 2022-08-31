import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:webview_flutter/src/webview.dart';

import '../../../support/utils/event_trigger.dart';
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
  void shareLinkDrive() {
    onTapShareDrive?.call();
    Clipboard.setData(ClipboardData(text: driveLink));
    EventTrigger.triggerEvent(event: Event.compartilhou_wallet);

    Future.delayed(const Duration(seconds: 2), () => Share.share(driveLink));
  }
}
