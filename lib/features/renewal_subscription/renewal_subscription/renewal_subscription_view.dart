import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/localize.dart';

abstract class RenewalSubscriptionViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  String get linkStripe;
  bool get isSecondLoading;

  void runJavascript();
  void changeSecondaryLoading();
  void updateWebViewController(WebViewController controller);
}

class RenewalSubscriptionView<ViewModel extends RenewalSubscriptionViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const RenewalSubscriptionView({super.key, required this.viewModel});

  Widget get _secondLoadingPlaceholder {
    if (!viewModel.isSecondLoading) return Container();

    return Container(color: Colors.white, child: const LoadingPlaceholder());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.signatureTitle,
      extendBodyBehindAppBar: true,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) {
            return const LoadingPlaceholder();
          }

          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: WebView(
                  initialUrl: viewModel.linkStripe,
                  javascriptMode: JavascriptMode.unrestricted,
                  onWebViewCreated: viewModel.updateWebViewController,
                  onPageFinished: (_) => viewModel.changeSecondaryLoading(),
                  onProgress: (_) => viewModel.runJavascript(),
                ),
              ),
              _secondLoadingPlaceholder,
            ],
          );
        },
      ),
    );
  }
}
