import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../shared/models/myself_model.dart';
import '../../../support/utils/constants.dart';
import 'onboarding_view_controller.dart';

class OnboardingViewModel extends OnboardingProtocol {
  final Myself user;

  OnboardingViewModel({required this.user});

  @override
  String get urlFileCollection {
    return '${Constants.urlTypeForm}?user_id=${user.userId}&user_email=${user.email}';
  }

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
