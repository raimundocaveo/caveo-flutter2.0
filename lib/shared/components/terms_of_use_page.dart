import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../support/styles/application_typography.dart';

class TermsOfUsePage extends StatefulWidget {
  const TermsOfUsePage({Key key}) : super(key: key);

  @override
  State<TermsOfUsePage> createState() => _TermsOfUsePageState();
}

class _TermsOfUsePageState extends State<TermsOfUsePage> {
  WebViewController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9FA),
        title: const Text(
          'Termos de Uso',
          style: ApplicationTypography.appbarTextDark,
        ),
        elevation: 0,
        leading: BackButton(
          color: Colors.blueGrey,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: WebView(
        initialUrl: 'https://admin.caveo.com.br/terms',
        javascriptMode: JavascriptMode.unrestricted,
        onPageStarted: (url) {},
      ),
    );
  }
}
