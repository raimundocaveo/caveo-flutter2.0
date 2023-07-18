import 'package:flutter/material.dart';

class DefaultScrollView extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool hasScrollBody;

  const DefaultScrollView({
    super.key,
    this.hasScrollBody = false,
    this.padding = const EdgeInsets.symmetric(),
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: hasScrollBody,
          child: Padding(
            padding: padding,
            child: child,
          ),
        )
      ],
    );
  }
}
