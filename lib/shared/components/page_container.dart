import 'package:flutter/material.dart';

import '../../support/styles/application_typography.dart';
import '../../support/styles/decorations/box_decorations.dart';

class PageContainer extends StatelessWidget {
  final Widget child;
  final Widget floatingActionButton;
  final String pageTitle;

  const PageContainer({
    Key key,
    @required this.child,
    this.pageTitle,
    this.floatingActionButton,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: Text(
          pageTitle,
          style: ApplicationTypography.appbarText,
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecorationApp.baseGradientBackground,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Container(
              decoration: BoxDecorationApp.containerTopRounded,
              child: child,
            ),
          ),
        ],
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}
