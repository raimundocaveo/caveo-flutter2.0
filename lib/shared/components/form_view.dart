import 'package:flutter/material.dart';

import '../../support/styles/application_typography.dart';
import '../../support/styles/decorations/box_decorations.dart';

class FormView extends StatefulWidget {
  final Widget content;
  final Widget bottonButton;
  final Widget floatingActionButton;
  final FloatingActionButtonLocation floatingActionButtonLocation;
  final String title;
  final String pageTitle;
  final List<Widget> actions;

  const FormView(
      {Key key,
      @required this.pageTitle,
      this.content,
      this.title,
      this.floatingActionButton,
      this.floatingActionButtonLocation,
      this.bottonButton,
      this.actions})
      : super(key: key);

  @override
  FormViewState createState() => FormViewState();
}

class FormViewState extends State<FormView> {
  Widget _buildTitleHeader(BuildContext context) {
    if (widget.title != null) {
      return Padding(
        padding: const EdgeInsets.only(top: 20.0, left: 24.0, right: 24.0),
        child: Text(
          widget.title ?? '',
          style: ApplicationTypography.titleLogin,
        ),
      );
    }
    return Container();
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
        title: Text(widget.pageTitle, style: ApplicationTypography.appbarText),
      ),
      bottomNavigationBar: widget.bottonButton,
      body: Container(
        decoration: BoxDecorationApp.baseGradientBackground,
        child: SingleChildScrollView(
          child: Container(
            decoration: BoxDecorationApp.containerTopRounded,
            height: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - kToolbarHeight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [_buildTitleHeader(context), widget.content],
            ),
          ),
        ),
      ),
    );
  }
}
