import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/localize.dart';

abstract class SignatureViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  String get linkStripe;
  bool get isSecondLoading;

  void runJavascript();
  void changeSecondaryLoading();
  void updateWebViewController(WebViewController controller);
}

class SignatureView<ViewModel extends SignatureViewModelProtocol>
    extends StatelessWidget {
  final ViewModel viewModel;

  const SignatureView({super.key, required this.viewModel});

  Widget get _secondLoadingPlaceholder {
    if (!viewModel.isSecondLoading) return Container();

    return Container(color: Colors.white, child: const LoadingPlaceholder());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.signatureTitle,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, _) {
          if (viewModel.isLoading) {
            return const LoadingPlaceholder();
          }

          return Stack(
            children: [
              // WebView(
              //   initialUrl: viewModel.linkStripe,
              //   javascriptMode: JavascriptMode.unrestricted,
              //   onWebViewCreated: viewModel.updateWebViewController,
              //   onPageFinished: (_) => viewModel.changeSecondaryLoading(),
              //   onProgress: (_) => viewModel.runJavascript(),
              // ),
              _secondLoadingPlaceholder,
            ],
          );
        },
      ),
    );
  }
}

class JavascriptMode {}
