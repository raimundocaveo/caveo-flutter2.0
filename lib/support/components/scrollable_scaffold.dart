import 'package:flutter/widgets.dart';

import '../../design-system/tokens.dart';
import 'default_new_scaffold.dart';

class ScrollableScaffold extends StatelessWidget {
  final Widget body;
  final Widget? floatingFooter;
  final String title;

  const ScrollableScaffold({
    required this.body,
    this.floatingFooter,
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return DefaultNewScaffold(
      title: title,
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
            Positioned(
              left: 0,
              right: 0,
              bottom: bottom(bottomInset),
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

  double bottom(double bottomInset) {
    return bottomInset > 0
        ? Tokens.spacing.s48
        : bottomInset + Tokens.spacing.s20;
  }
}
