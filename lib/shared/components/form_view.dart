import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class FormView extends StatefulWidget {
  final Widget content;
  final Widget floatingActionButton;
  final FloatingActionButtonLocation floatingActionButtonLocation;
  final String title;
  final String pageTitle;
  FormView(
      {Key key,
      @required this.pageTitle,
      this.content,
      this.title,
      this.floatingActionButton,
      this.floatingActionButtonLocation})
      : super(key: key);

  @override
  FormViewState createState() => FormViewState();
}

class FormViewState extends State<FormView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          floatingActionButton: widget.floatingActionButton,
          floatingActionButtonLocation: widget.floatingActionButtonLocation,
          body: Stack(
            children: [
              Container(
                height: 120.0,
                child: AppBar(
                  centerTitle: true,
                  flexibleSpace: Container(
                    decoration: CaveoGradients.baseGradient(context),
                  ),
                  title: Text(widget.pageTitle, style: TextStyles.appbarText),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top:60.0),
                decoration: _buildViewContainerDecoration(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [_buildTitleHeader(context), widget.content],
                ),
              ),
            ],
          )),
    );
  }

  Padding _buildTitleHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20.0,
        left: 24.0,
        right: 24.0,
      ),
      child: Text(
        widget.title,
        style: TextStyles.titleLogin,
      ),
    );
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(24.0),
          topRight: const Radius.circular(24.0),
        ));
  }
}
