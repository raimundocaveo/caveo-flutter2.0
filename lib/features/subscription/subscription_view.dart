import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../../shared/utils/gradients.dart';
import '../../support/placeholders/empty_placeholder.dart';
import '../../support/styles/application_typography.dart';
import '../../support/utils/localize.dart';

abstract class SubscriptionViewModelProtocol {
  void didTapPage();
}

class SubscriptionView extends StatelessWidget {
  final SubscriptionViewModelProtocol viewModel;

  const SubscriptionView({Key key, this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(l10n.signature, style: ApplicationTypography.poppinsMediumWhite(18)),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: EmptyPlaceholder(message: l10n.canceledSubscription),
      floatingActionButton: Container(
        padding: const EdgeInsets.only(left: 32),
        child: RoundedButton(
          label: l10n.comeBack,
          onPressed: () {
            viewModel.didTapPage();
          },
        ),
      ),
    );
  }
}
