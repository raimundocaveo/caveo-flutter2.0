import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
import '../../shared/components/previous_button.dart';

class DefaultNewScaffold extends StatelessWidget {
  final Object title;
  final String? subtitle;
  final Widget body;
  final double? curveAppBar;
  final double? toolbarHeight;
  final Widget? appBarButton;
  final List<Widget>? actions;
  final bool? extendBodyBehindAppBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final VoidCallback? onTap;
  final bool? autoResize;
  final Widget? goBackButton;
  final Widget? bottomSheet;
  final Widget? bottomNavigationBar;
  final IconData? iconGoBack;

  const DefaultNewScaffold({
    super.key,
    this.actions,
    this.curveAppBar,
    this.appBarButton,
    this.toolbarHeight,
    this.extendBodyBehindAppBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.onTap,
    this.subtitle,
    this.autoResize,
    required this.title,
    required this.body,
    this.goBackButton,
    this.bottomSheet,
    this.bottomNavigationBar,
    this.iconGoBack,
  });

  @override
  Widget build(BuildContext context) {
    final canGoBack = Navigator.canPop(context);

    return Scaffold(
      resizeToAvoidBottomInset: autoResize ?? true,
      extendBodyBehindAppBar: extendBodyBehindAppBar ?? false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        automaticallyImplyLeading: false,
        flexibleSpace: _buildFlexibleAppBar(context, canGoBack),
        toolbarHeight: 50,
      ),
      body: body,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: floatingActionButton,
      ),
      floatingActionButtonLocation: floatingActionButtonLocation ??
          FloatingActionButtonLocation.centerFloat,
      bottomSheet: bottomSheet ?? const SizedBox.shrink(),
      bottomNavigationBar: bottomNavigationBar ?? const SizedBox.shrink(),
    );
  }

  Widget _buildFlexibleAppBar(BuildContext context, bool canGoBack) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _buildAppBarContent(context, canGoBack),
        appBarButton ?? const SizedBox.shrink(),
      ],
    );
  }

  Widget _buildAppBarContent(BuildContext context, bool canGoBack) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: canGoBack
                ? PreviousButton(
                    onTap: onTap,
                    icon: iconGoBack,
                  )
                : goBackButton ?? const SizedBox.square(dimension: 30),
          ),
        ),
        Center(
          child: _buildTitle(context),
        ),
        if (actions != null && actions!.isNotEmpty)
          Align(
            alignment: Alignment.centerRight,
            child: _buildAction(),
          ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Container(
      constraints:
          BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
      child: title is String
          ? Text(
              title as String,
              softWrap: true,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.darkBackground.s500,
              ),
            )
          : title as Widget,
    );
  }

  Widget? _buildAction() {
    if (actions != null && actions!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.all(0),
        child: actions!.first,
      );
    }
    return null;
  }
}
