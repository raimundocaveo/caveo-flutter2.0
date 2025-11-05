import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FaceRecognitionScaffoldWidget extends StatelessWidget {
  const FaceRecognitionScaffoldWidget({
    super.key,
    required this.title,
    this.description,
    required this.body,
    this.bottomNavigation,
    this.leading,
  });

  final Widget title;
  final Widget? description;
  final Widget body;
  final Widget? bottomNavigation;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true,
        persistentFooterAlignment: AlignmentDirectional.bottomCenter,
        bottomNavigationBar:
            bottomNavigation != null ? bottomNavigation! : const SizedBox(),
        appBar: AppBar(
          leading: leading ??
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  context.pop();
                },
              ),
        ),
        body: SafeArea(
          minimum: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                title,
                const SizedBox(height: 8),
                description != null ? description! : const SizedBox(),
                const SizedBox(height: 24),
                body
              ],
            ),
          ),
        ));
  }
}
