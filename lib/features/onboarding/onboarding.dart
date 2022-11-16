import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../shared/utils/gradients.dart';
import '../../support/styles/application_typography.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  late WebViewController _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Apresentação',
          style: ApplicationTypography.appbarText,
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      body: Stack(
        children: [
          WebView(
            onWebViewCreated: (controller) {
              _controller = controller;
            },
            navigationDelegate: ((request) {
              if (request.url.contains('https://www.typeform.com/')) {
                print('Trying to open Gmail');
                Navigator.pop(context); // Close current window
                return NavigationDecision.prevent; // P
              }
              return NavigationDecision.navigate;
            }),
            initialUrl: 'https://form.typeform.com/to/b2XmyPxA?typeform-source=trello.com',
            javascriptMode: JavascriptMode.unrestricted,
            //   onWebViewCreated: viewModel.updateWebViewController,
            //   onPageFinished: (_) => viewModel.changeSecondaryLoading(),
            onPageFinished: (_) {
              // print('tentou fechar');
              // _controller.runJavascriptReturningResult('''window.open("", "_blank", "");''').then((value) {
              //   print('LOGGGG');
              //   print(value);
              // });
            },
          ),
        ],
      ),
    );
  }
}
