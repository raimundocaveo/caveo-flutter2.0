import 'package:flutter/material.dart';

import '../../support/components/default_new_scaffold.dart';
import '../../support/extensions/container_extension.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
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
        style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      floatingActionButton: widget.floatingActionButton,
      floatingActionButtonLocation: widget.floatingActionButtonLocation,
      title: widget.pageTitle!,
      actions: widget.actions,
      body: Stack(
        children: [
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
