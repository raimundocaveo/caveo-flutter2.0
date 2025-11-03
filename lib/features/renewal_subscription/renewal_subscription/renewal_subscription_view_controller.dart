import 'package:flutter/material.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import 'renewal_subscription_view.dart';

/// Protocol que estende a camada de apresentação com lógica de navegação
///
/// Separa responsabilidades:
/// - [RenewalSubscriptionViewModelProtocol]: Lógica de apresentação (UI state)
/// - [RenewalSubscriptionProtocol]: Lógica de controle (navegação, callbacks)
abstract class RenewalSubscriptionProtocol
    extends RenewalSubscriptionViewModelProtocol {
  /// Callback executado quando falha ao obter link do Stripe
  void Function(String error)? onFailureGetLink;

  /// Callback executado quando renovação é concluída com sucesso
  void Function()? onSuccessRenewalSubscription;
}

class RenewalSubscriptionViewModelController extends StatefulWidget {
  final RenewalSubscriptionProtocol viewModel;

  const RenewalSubscriptionViewModelController({
    super.key,
    required this.viewModel,
  });

  @override
  State<RenewalSubscriptionViewModelController> createState() =>
      _RenewalSubscriptionViewModelControllerState();
}

class _RenewalSubscriptionViewModelControllerState
    extends State<RenewalSubscriptionViewModelController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getWebViewLink();
  }

  @override
  Widget build(BuildContext context) {
    return RenewalSubscriptionView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessRenewalSubscription = () {
      Navigator.pushNamedAndRemoveUntil(
        context,
        HomeFactory.route,
        ModalRoute.withName('/'),
      );
    };

    widget.viewModel.onFailureGetLink = (error) {
      final l10n = Localize.instance.l10n;

      Navigator.pop(context);
      showDefaultBottomSheet(
        context: context,

        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };
  }
}
