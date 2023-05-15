// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/get_renewal_link_use_case.dart';
import 'renewal_subscription_view_controller.dart';

class RenewalSubscriptionViewModel extends RenewalSubscriptionProtocol {
  String? _link;
  bool? _isLoading;
  bool? _isSecondLoading;

  late WebViewController _webViewController;
  final GetRenewalLinkUseCaseProtocol getRenewalLinkUseCase;

  RenewalSubscriptionViewModel({required this.getRenewalLinkUseCase});

  @override
  String get linkStripe => _link ?? '';

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  bool get isSecondLoading => _isSecondLoading ?? false;

  @override
  void updateWebViewController(WebViewController controller) {
    _webViewController = controller;
  }

  @override
  void getWebViewLink() {
    _changeLoadingStatus(true);
    getRenewalLinkUseCase.execute(
      success: (message) {
        _link = message;
        _isSecondLoading = true;
        _changeLoadingStatus(false);
        EventTrigger.triggerEvent(event: Event.visualizou_renovacao_assinatura);
      },
      failure: (error) {
        onFailureGetLink?.call(error.description);
        _changeLoadingStatus(true);
      },
    );
  }

  @override
  void runJavascript() {
    _webViewController.runJavascript(Constants.removeStripeHeaderScript);

    _webViewController.currentUrl().then((link) => _verifyRenewalSuccess(link ?? ''));
  }

  @override
  void changeSecondaryLoading() {
    _webViewController.runJavascript(Constants.removeStripeHeaderScript).whenComplete(() {
      _isSecondLoading = false;
      Future.delayed(const Duration(milliseconds: 500), () {
        notifyListeners();
      });
    });
  }

  void _verifyRenewalSuccess(String link) {
    if (link.contains('/successful-subscription-renewal')) {
      onSuccessRenewalSubscription?.call();
    }
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
