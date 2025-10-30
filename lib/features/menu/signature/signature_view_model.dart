// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/utils/constants.dart';
import '../use_cases/get_link_signature_use_case.dart';
import 'signature_view_controller.dart';

class SignatureViewModel extends SignatureProtocol {
  String? _link;
  bool? _isLoading;
  bool? _isSecondLoading;

  late WebViewController _webViewController;
  final GetLinkSignatureUseCaseProtocol getLinkSignatureUseCase;

  SignatureViewModel({required this.getLinkSignatureUseCase});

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
  void getLinkWebView() {
    _changeLoadingStatus(true);
    getLinkSignatureUseCase.execute(
      success: (message) {
        _link = message.link;
        _changeLoadingStatus(false);
        _isSecondLoading = true;
      },
      failure: (error) {
        if (error.statusCode == 422) {
          onFailureGetLink?.call(error.description);
        } else {
          onFailure?.call(error.description);
        }

        _changeLoadingStatus(true);
      },
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void runJavascript() {
    _webViewController.runJavaScript(Constants.removeStripeHeaderScript);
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
}
