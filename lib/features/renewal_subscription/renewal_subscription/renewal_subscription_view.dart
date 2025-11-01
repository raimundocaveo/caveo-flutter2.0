import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/localize.dart';

abstract class RenewalSubscriptionViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get stripeLink;
  bool get isSecondLoading;

  WebViewController get controller;

  void runJavascript();
  void changeSecondaryLoading();
  void getWebViewLink();
}

class RenewalSubscriptionView extends StatelessWidget {
  final RenewalSubscriptionViewModelProtocol viewModel;

  const RenewalSubscriptionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      curveAppBar: 0,
      title: l10n.signatureTitle,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) {
            return const LoadingPlaceholder();
          }

          return Stack(
            children: [
              WebViewWidget(controller: viewModel.controller),
              _secondLoadingPlaceholder(),
            ],
          );
        },
      ),
    );
  }

  Widget _secondLoadingPlaceholder() {
    if (!viewModel.isSecondLoading) return const SizedBox.shrink();
    return Container(color: AppColors.white, child: const LoadingPlaceholder());
  }
}
