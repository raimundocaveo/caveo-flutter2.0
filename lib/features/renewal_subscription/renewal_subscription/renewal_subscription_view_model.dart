import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/get_renewal_link_use_case.dart';
import 'renewal_subscription_view_controller.dart';

class RenewalSubscriptionViewModel extends RenewalSubscriptionProtocol {
  String? _renewalLink;
  bool _isLoading = false;
  bool _isSecondLoading = false;

  late final WebViewController _webViewController;
  final GetRenewalLinkUseCaseProtocol getRenewalLinkUseCase;

  RenewalSubscriptionViewModel({required this.getRenewalLinkUseCase}) {
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (_) => runJavascript(),
          onPageFinished: (_) => changeSecondaryLoading(),
        ),
      );
  }

  // MARK: - Getters
  @override
  String get stripeLink => _renewalLink ?? '';

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isSecondLoading => _isSecondLoading;

  @override
  WebViewController get controller => _webViewController;

  // MARK: - Logic
  @override
  void getWebViewLink() {
    _changeLoadingStatus(true);

    getRenewalLinkUseCase.execute(
      success: (renewalLink) {
        _renewalLink = renewalLink;
        _isSecondLoading = true;

        // Carrega a URL diretamente no controller
        _webViewController.loadRequest(Uri.parse(_renewalLink!));

        _changeLoadingStatus(false);
        EventTrigger.triggerEvent(event: Event.visualizouRenovacaoAssinatura);
      },
      failure: (error) {
        onFailureGetLink?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  @override
  void runJavascript() {
    _webViewController.runJavaScript(Constants.removeStripeHeaderScript);

    _webViewController.currentUrl().then((link) {
      _verifyRenewalSuccess(link ?? '');
    });
  }

  @override
  void changeSecondaryLoading() {
    _webViewController
        .runJavaScript(Constants.removeStripeHeaderScript)
        .whenComplete(() {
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
