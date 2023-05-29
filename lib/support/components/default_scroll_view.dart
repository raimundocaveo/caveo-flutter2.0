import 'package:flutter/material.dart';

class DefaultScrollView extends StatelessWidget {
  final bool? hasScrollBody;
  final Widget child;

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
