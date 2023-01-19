import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/utils/localize.dart';

abstract class OnboardingViewModelProtocol {
  String get idUser;
  String get ulrFileCollection;
  Future<bool> didTapPreviousStep();
  void checkUrl(InAppWebViewController controller, Uri? uri);
}

// POC Production
class OnboardingView<ViewModel extends OnboardingViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const OnboardingView({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.documentCollectionTitle),
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      body: WillPopScope(
        onWillPop: viewModel.didTapPreviousStep,
        child: InAppWebView(
          initialUrlRequest: URLRequest(
            url: Uri.parse(viewModel.ulrFileCollection),
          ),
          onPageCommitVisible: viewModel.checkUrl,
          initialOptions: InAppWebViewGroupOptions(
            crossPlatform: InAppWebViewOptions(
              mediaPlaybackRequiresUserGesture: false,
            ),
          ),
          androidOnPermissionRequest: (
            InAppWebViewController controller,
            String origin,
            List<String> resources,
          ) async {
            return PermissionRequestResponse(resources: resources, action: PermissionRequestResponseAction.GRANT);
          },
        ),
      ),
    );
  }
}
