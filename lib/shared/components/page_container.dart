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
      title: Text(
        pageTitle,
        style: TextStyles.appbarText,
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    List<Widget> children = [];

    if (rounded) {
      children.add(Container(
        height: 250.0,
        child: _buildAppBar(context),
      ));
    }
    children.add(Container(
        margin: rounded ? EdgeInsets.only(top: 60 + AppBar().preferredSize.height) : null,
        decoration: _buildViewContainerDecoration(context),
        child: Padding(
          padding: padding ?? null,
          child: child,
        )));

    return Stack(children: children);
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15.0),
          topRight: Radius.circular(15.0),
        ));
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
