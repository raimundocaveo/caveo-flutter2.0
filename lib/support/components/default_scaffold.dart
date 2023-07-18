import 'package:flutter/material.dart';

import '../styles/decorations/box_decorations.dart';

class DefaultScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  const DefaultScaffold({
    super.key,
    this.actions,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: actions,
        title: Text(title),
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecorationApp.baseGradientBackground,
          ),
          Container(
            height: MediaQuery.of(context).size.height - kToolbarHeight,
            decoration: BoxDecorationApp.containerTopRounded,
            child: body,
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: floatingActionButton,
      ),
      floatingActionButtonLocation: floatingActionButtonLocation ?? FloatingActionButtonLocation.centerFloat,
    );
  }
}
