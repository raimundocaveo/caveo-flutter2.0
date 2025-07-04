import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class DigitalCertificateScaffoldWidget extends StatelessWidget {
  final Widget topBar;
  final Widget content;
  final Widget bottomBar;
  final Future<void> Function() onRefresh;
  final Color? backgroundColor;
  final Color? appBarBackgroundColor;
  final Color? contentBackgroundColor;

  const DigitalCertificateScaffoldWidget({
    super.key,
    required this.topBar,
    required this.content,
    required this.bottomBar,
    required this.onRefresh,
    this.backgroundColor,
    this.appBarBackgroundColor,
    this.contentBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor ?? Tokens.colors.lightBackground.s500,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: appBarBackgroundColor ?? Tokens.colors.darkBackground.s500,
        surfaceTintColor: appBarBackgroundColor ?? Tokens.colors.darkBackground.s500,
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
                color: contentBackgroundColor ?? Tokens.colors.lightBackground.s100,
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