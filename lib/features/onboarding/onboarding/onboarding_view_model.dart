import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../support/utils/constants.dart';
import 'onboarding_view_controller.dart';

class OnboardingViewModel extends OnboardingProtocol {
  @override
  Future<bool> didTapPreviousStep() async {
    onTapPreviousStep?.call();
    return true;
  }

  @override
  void checkUrl(InAppWebViewController controller, Uri? uri) {
    if (uri.toString().contains(Constants.caveoUrl)) {
      onSuccessDocumentDelivery?.call();
    }
  }
}
