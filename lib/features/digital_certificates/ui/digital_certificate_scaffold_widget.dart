import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class DigitalCertificateScaffoldWidget extends StatelessWidget {
  final Widget topBar;
  final Widget content;
  final Widget bottomBar;
  final Future<void> Function() onRefresh;

  const DigitalCertificateScaffoldWidget({
    super.key,
    required this.topBar,
    required this.content,
    required this.bottomBar,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tokens.colors.lightBackground.s500,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Tokens.colors.darkBackground.s500,
        surfaceTintColor: Tokens.colors.darkBackground.s500,
        automaticallyImplyLeading: false,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            topBar,
            Expanded(
              child: Container(
                color: Tokens.colors.lightBackground.s100,
                child: RefreshIndicator(
                  onRefresh: onRefresh,
                  child: content,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: bottomBar,
    );
  }
}