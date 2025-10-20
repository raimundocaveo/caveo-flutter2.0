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

  void runJavascript();
  void changeSecondaryLoading();
  void updateWebViewController(WebViewController controller);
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
              // WebView(
              //   initialUrl: viewModel.stripeLink,
              //   javascriptMode: JavascriptMode.unrestricted,
              //   onWebViewCreated: viewModel.updateWebViewController,
              //   onPageFinished: (_) => viewModel.changeSecondaryLoading(),
              //   onProgress: (_) => viewModel.runJavascript(),
              // ),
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
