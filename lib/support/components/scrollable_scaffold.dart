import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../../design-system/tokens.dart';
import 'default_new_scaffold.dart';

class ScrollableScaffold extends StatelessWidget {
  final Widget body;
  final Widget? floatingFooter;
  final Widget? floatingActionButton;
  final String title;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final IconData? iconGoBack;

  const ScrollableScaffold({
    required this.body,
    this.floatingFooter,
    required this.title,
    this.floatingActionButton,
    super.key,
    this.floatingActionButtonLocation,
    this.iconGoBack,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return DefaultNewScaffold(
      iconGoBack: iconGoBack,
      title: title,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                left: Tokens.spacing.s20,
                right: Tokens.spacing.s20,
                top: Tokens.spacing.s20,
                bottom: Tokens.spacing.s80,
              ),
              child: body,
            ),
          ),
          if (floatingFooter != null)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              left: 0,
              right: 0,
              bottom: bottomInset > 0
                  ? Tokens.spacing.s8
                  : bottomInset + Tokens.spacing.s8,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
                child: SafeArea(
                  minimum: EdgeInsets.only(bottom: Tokens.spacing.s32),
                  child: floatingFooter!,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
