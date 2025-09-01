import 'package:flutter/material.dart';

import '../../tokens.dart';

class TrayWidget extends StatelessWidget {
  final double minHeight;
  final double maxHeight;
  final List<Widget> children;

  const TrayWidget({
    super.key,
    this.minHeight = 0.4,
    this.maxHeight = 0.9,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      minChildSize: minHeight,
      maxChildSize: maxHeight,
      initialChildSize: minHeight,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Tokens.colors.neutralLight.s50,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(Tokens.spacing.s16),
              topRight: Radius.circular(Tokens.spacing.s16),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 15,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: Tokens.spacing.s20,
              right: Tokens.spacing.s20,
              bottom:
                  MediaQuery.of(context).viewInsets.bottom + Tokens.spacing.s20,
            ),
            child: CustomScrollView(
              controller: scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: Center(
                    child: Icon(
                      Icons.horizontal_rule_rounded,
                      color: Tokens.colors.lightBackground.s600,
                      size: 55,
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildListDelegate(children),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
