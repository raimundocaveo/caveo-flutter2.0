import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../utils/app_text_styles.dart';

class DialogTermsOfUse extends StatefulWidget {
  const DialogTermsOfUse({Key key}) : super(key: key);

  @override
  State<DialogTermsOfUse> createState() => _DialogTermsOfUseState();
}

class _DialogTermsOfUseState extends State<DialogTermsOfUse> {
  WebViewController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF9F9FA),
        title: Text(
          'Termos de Uso',
          style: TextStyles.appbarTextDark,
        ),
        centerTitle: true,
        elevation: 0,
        leading: BackButton(
          color: Colors.blueGrey,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: WebView(
          initialUrl:
              'https://docs.google.com/document/d/e/2PACX-1vRVYxBCOm5PsmpbBn24tLDLDsSjGX8p1GNzOmqT5ff2elyDRoFY_jiONsMbxpUu7_6AaG5Fn_YA9I6W/pub',
          javascriptMode: JavascriptMode.unrestricted,
          onPageStarted: (url) {
            if (url.contains('docs.google')) {
              Future.delayed(Duration(milliseconds: 100), () {
                controller.runJavascript("document.getElementById('banners').remove()");
              });
            }
          },
          onWebViewCreated: (controller) {
            this.controller = controller;
          }),
    );
  }
}
