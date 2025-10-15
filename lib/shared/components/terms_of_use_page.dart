import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../config/config_provider.dart';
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
            Navigator.pop(context);
          },
        ),
      ),
      body: WebView(
  initialUrl: '${ConfigProvider.instance.baseAdminUrl.toString()}/terms',
        javascriptMode: JavascriptMode.unrestricted,
        onPageStarted: (url) {},
      ),
    );
  }
}
