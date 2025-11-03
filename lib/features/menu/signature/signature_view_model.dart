import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/utils/constants.dart';
import '../use_cases/get_link_signature_use_case.dart';
import 'signature_view_controller.dart';

class SignatureViewModel extends SignatureProtocol {
  String? _link;
  bool _isLoading = false;
  bool _isSecondLoading = false;

  late final WebViewController _webViewController;
  final GetLinkSignatureUseCaseProtocol getLinkSignatureUseCase;

  SignatureViewModel({required this.getLinkSignatureUseCase}) {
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
  String get linkStripe => _link ?? '';

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isSecondLoading => _isSecondLoading;

  @override
  WebViewController get controller => _webViewController;

  // MARK: - Logic
  @override
  void getLinkWebView() {
    _changeLoadingStatus(true);

    getLinkSignatureUseCase.execute(
      success: (message) {
        _link = message.link;
        _webViewController.loadRequest(Uri.parse(_link!));
        _changeLoadingStatus(false);
        _isSecondLoading = true;
        notifyListeners();
      },
      failure: (error) {
        if (error.statusCode == 422) {
          onFailureGetLink?.call(error.description);
        } else {
          onFailure?.call(error.description);
        }

        _changeLoadingStatus(false);
      },
    );
  }

  void _changeLoadingStatus(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void runJavascript() {
    _webViewController.runJavaScript(Constants.removeStripeHeaderScript);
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
}
