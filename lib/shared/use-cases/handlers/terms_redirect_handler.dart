import 'package:flutter/material.dart';

import '../../../support/utils/mobile_router.dart';
import '../../models/myself_model.dart';
import 'abstract_redirect_handler.dart';
import 'redirect_handler.dart';

final class TermsRedirectHandler extends AbstractRedirectHandler
    implements RedirectHandler {
  @override
  Future<void> handle(Myself? data) async {
    if (data == null) {
      return await super.handle(data);
    }

    if (!data.acceptedTermsOfUse!) {
      await MobileRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
          '/terms', (route) => false,
          arguments: data);
      return; // Return early to prevent redirecting to home
    }

    await super.handle(data);
  }
}
