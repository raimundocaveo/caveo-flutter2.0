import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';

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
    return Scaffold(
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
                title: Text(widget.pageTitle),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 80.0),
              decoration: _buildViewContainerDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [_buildTitleHeader(context), widget.content],
              ),
            ),
          ],
        ));
  }

  Padding _buildTitleHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 36.0,
        left: 24.0,
        right: 24.0,
      ),
      child: Text(
        widget.title,
        style: Theme.of(context).textTheme.headline6.copyWith(fontSize: 18.0),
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
