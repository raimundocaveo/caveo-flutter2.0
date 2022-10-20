import 'package:flutter/material.dart';

import '../../support/extensions/container_extension.dart';
import '../../support/styles/application_colors.dart';
import '../../support/styles/application_typography.dart';
import '../../support/styles/decorations/box_decorations.dart';

class FormView extends StatefulWidget {
  final Widget? content;
  final Widget? bottonButton;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final String? title;
  final String? pageTitle;
  final List<Widget>? actions;
  final bool isScrollable;

  const FormView({
    super.key,
    required this.pageTitle,
    this.content,
    this.title,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottonButton,
    this.actions,
    this.isScrollable = false,
  });

  @override
  FormViewState createState() => FormViewState();
}

class FormViewState extends State<FormView> {
  Widget _buildTitleHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0, left: 24.0, right: 24.0),
      child: Text(
        widget.title ?? '',
        style: ApplicationTypography.titleLogin,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: EdgeInsets.zero,
        child: widget.floatingActionButton,
      ),
      floatingActionButtonLocation: widget.floatingActionButtonLocation,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        actions: widget.actions,
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: Text(widget.pageTitle!, style: ApplicationTypography.appbarText),
      ),
      bottomNavigationBar: widget.bottonButton,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecorationApp.baseGradientBackground,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 300,
              color: ApplicationColors.white,
            ),
          ),
          Container(
            decoration: BoxDecorationApp.containerTopRounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [_buildTitleHeader(context), widget.content!],
            ),
          ).scrollable(isScrollable: widget.isScrollable),
        ],
      ),
    );
  }
}
