import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';

import '../../shared/services/storage_service.dart';
import '../../shared/utils/gradients.dart';
import '../../support/styles/application_typography.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  late InAppWebViewController _webViewController;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Coleta de documentos',
          style: ApplicationTypography.appbarText,
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      body: WillPopScope(
        onWillPop: () async {
          return true;
        },
        child: InAppWebView(
          initialUrlRequest: URLRequest(
            url: Uri.https('vqgoa3u5t30.typeform.com', 'to/T09GMA5A', {'typeform-source': 'trello.com'}),
          ),
          onPageCommitVisible: (con, uri) {
            if (uri.toString().contains('https://www.caveo.com.br/')) {
              final storage = Provider.of<StorageService>(context, listen: false);
              storage.setValue(key: 'document_collected', value: false);
              Navigator.pop(context);
            }
          },
          initialOptions: InAppWebViewGroupOptions(
            crossPlatform: InAppWebViewOptions(
              mediaPlaybackRequiresUserGesture: false,
            ),
          ),
          onWebViewCreated: (InAppWebViewController controller) {
            _webViewController = controller;
          },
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
