import 'package:flutter/material.dart';

import '../../../shared/utils/launch_url.dart';
import 'privacy_policy_view.dart';

class PrivacyPolicyViewModel extends PrivacyPolicyViewModelProtocol {
  //
  @override
  bool setCheckBox(bool check) {
    notifyListeners();

    return check;
  }

  @override
  bool validateCheckBox(bool check) {
    if (check) return false;
    return true;
  }

  @override
  void openTermOfUser() {
    LaunchUrl.launchInBrowser('https://flutter.io');
  }

  @override
  void didTapAcceptTermOfUser(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  String get url => 'wwww.goggle.com';
}
