import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class PageContainer extends StatelessWidget {
  final bool rounded;
  final EdgeInsets padding;
  final Widget child;
  final Widget floatingActionButton;
  final String pageTitle;

  const PageContainer(
      {Key key, @required this.child, this.pageTitle, this.floatingActionButton, this.rounded = false, this.padding = EdgeInsets.zero})
      : super(key: key);

  Widget _buildAppBar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      flexibleSpace: Container(
        decoration: CaveoGradients.baseGradient(context),
      ),
      title: Text(pageTitle, style: TextStyles.appbarText,),
    );
  }

  Widget _buildBody(BuildContext context) {
    List<Widget> children = [];

    if (rounded) {
      children.add(Container(

        height: 120.0,
        child: _buildAppBar(context),
      ));
    }

    children.add(Container(
      margin: rounded ? EdgeInsets.only(top: 100.0) : null,
      decoration: _buildViewContainerDecoration(context),
      child: Padding(
        padding: padding ?? null,
        child: child,
      )
    ));

    return Stack(children: children);
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return rounded ? BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(24.0),
          topRight: const Radius.circular(24.0),
        )) : null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: !rounded ? _buildAppBar(context) : null,
      body: _buildBody(context),
      floatingActionButton: floatingActionButton,
    );
  }
}
