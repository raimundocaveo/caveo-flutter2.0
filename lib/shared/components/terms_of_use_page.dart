import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';

class TermsOfUsePage extends StatefulWidget {
  const TermsOfUsePage({super.key});

  @override
  State<TermsOfUsePage> createState() => _TermsOfUsePageState();
}

class _TermsOfUsePageState extends State<TermsOfUsePage> {
  late WebViewController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9FA),
        title: Text(
          'Termos de Uso',
          style: AppFonts.golosTextMedium(17, AppColors.grey01),
        ),
        elevation: 0,
        leading: BackButton(
          color: Colors.blueGrey,
          onPressed: () {
            context.pop();
          },
        ),
      ),
      // body: WebView(
      //   initialUrl: '${env.BASE_ADMIN_URL_PRODUCTION}/terms',
      //   javascriptMode: JavascriptMode.unrestricted,
      //   onPageStarted: (url) {},
      // ),
    );
  }
}
