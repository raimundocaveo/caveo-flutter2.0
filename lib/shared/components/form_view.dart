import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class FormView extends StatefulWidget {
  final Widget content;
  final Widget bottonButton;
  final Widget floatingActionButton;
  final FloatingActionButtonLocation floatingActionButtonLocation;
  final String title;
  final String pageTitle;
  final List<Widget> actions;

  FormView(
      {Key key,
      @required this.pageTitle,
      this.content,
      this.title,
      this.floatingActionButton,
      this.floatingActionButtonLocation, this.bottonButton, this.actions})
      : super(key: key);

  @override
  FormViewState createState() => FormViewState();
}

class FormViewState extends State<FormView> {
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
          flexibleSpace: Container(
            decoration: CaveoGradients.baseGradient(context),
          ),
          title: Text(widget.pageTitle, style: TextStyles.appbarText),
        ),
        bottomNavigationBar: widget.bottonButton,
        body: Stack(
          children: [
            Container(
              height:70,
              decoration: CaveoGradients.baseGradient(context),
            ),
            Container(

              decoration: _buildViewContainerDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [_buildTitleHeader(context), widget.content],
              ),
            ),
          ],
        ));
  }

  Widget _buildTitleHeader(BuildContext context) {
    if(widget.title != null){
      return Padding(
        padding: const EdgeInsets.only(
          top: 20.0,
          left: 24.0,
          right: 24.0,
        ),
        child: Text(
          widget.title ?? '',
          style: TextStyles.titleLogin,
        ),
      );
    }else{
      return SizedBox();
    }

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
