import 'package:flutter/material.dart';

class DefaultScrollView extends StatelessWidget {
  final Widget child;

  const DefaultScrollView({
    Key key,
    @required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          child: child,
        )
      ],
    );
  }
}
