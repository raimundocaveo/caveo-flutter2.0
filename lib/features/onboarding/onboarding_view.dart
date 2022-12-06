import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';

import '../../shared/services/storage_service.dart';
import '../../shared/utils/gradients.dart';
import '../../support/utils/localize.dart';

// POC Production
class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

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
        onWillPop: () async {
          Navigator.pop<bool>(context, false);
          return true;
        },
        child: InAppWebView(
          initialUrlRequest: URLRequest(
            url: Uri.https('vqgoa3u5t30.typeform.com', 'entregadocs'),
          ),
          onPageCommitVisible: (con, uri) {
            if (uri.toString().contains('https://www.caveo.com.br/')) {
              final storage = Provider.of<StorageService>(context, listen: false);
              storage.setValue(key: 'document_collected', value: true);
              Navigator.pop<bool>(context, true);
            }
          },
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
