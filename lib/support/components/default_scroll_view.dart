import 'package:flutter/material.dart';

class DefaultScrollView extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const DefaultScrollView({
    Key key,
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
    @required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: padding,
            child: child,
          ),
        )
      ],
    );
  }
}
