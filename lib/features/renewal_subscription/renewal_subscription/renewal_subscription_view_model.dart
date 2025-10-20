import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/get_renewal_link_use_case.dart';
import 'renewal_subscription_view_controller.dart';

class RenewalSubscriptionViewModel extends RenewalSubscriptionProtocol {
  String? _renewalLink;
  bool _isLoading = false;
  bool _isSecondLoading = false;

  late WebViewController _webViewController;
  final GetRenewalLinkUseCaseProtocol getRenewalLinkUseCase;

  RenewalSubscriptionViewModel({required this.getRenewalLinkUseCase});

  @override
  String get stripeLink => _renewalLink ?? '';

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isSecondLoading => _isSecondLoading;

  @override
  void updateWebViewController(WebViewController controller) {
    _webViewController = controller;
  }

  @override
  void getWebViewLink() {
    _changeLoadingStatus(true);
    getRenewalLinkUseCase.execute(
      success: (renewalLink) {
        _renewalLink = renewalLink;
        _isSecondLoading = true;
        _changeLoadingStatus(false);
        EventTrigger.triggerEvent(event: Event.visualizouRenovacaoAssinatura);
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao buscar link de renovação: ${error.description}');
        onFailureGetLink?.call(error.description);
      },
    );
  }

  @override
  void runJavascript() {
    _webViewController.runJavaScript(Constants.removeStripeHeaderScript);

    _webViewController.currentUrl().then((link) => _verifyRenewalSuccess(link ?? ''));
  }

  @override
  void changeSecondaryLoading() {
    _webViewController.runJavaScript(Constants.removeStripeHeaderScript).whenComplete(() {
      _isSecondLoading = false;
      Future.delayed(const Duration(milliseconds: 500), () {
        notifyListeners();
      });
    });
  }

  void _verifyRenewalSuccess(String renewalLink) {
    if (renewalLink.contains(Constants.stripeSuccessParam)) {
      onSuccessRenewalSubscription?.call();
    }
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
