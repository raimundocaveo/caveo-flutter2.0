import 'package:flutter/material.dart';

class DefaultScrollView extends StatelessWidget {
  final Widget child;
  final bool? hasScrollBody;

  const DefaultScrollView({
    super.key,
    this.hasScrollBody,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: hasScrollBody ?? false,
          child: child,
        )
      ],
    );
  }
}
