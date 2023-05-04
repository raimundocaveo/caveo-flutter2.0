import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/decorations/box_decorations.dart';

class PageContainer extends StatelessWidget {
  final Widget child;
  final Widget? floatingActionButton;
  final String? pageTitle;

  const PageContainer({
    super.key,
    required this.child,
    this.pageTitle,
    this.floatingActionButton,
  });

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
          pageTitle!,
          style: AppFonts.golosTextMedium(18, AppColors.white),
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
