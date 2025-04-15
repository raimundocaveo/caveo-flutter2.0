import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DocumentScaffoldWidget extends StatelessWidget {
  const DocumentScaffoldWidget({
    super.key,
    required this.title,
    this.description,
    required this.body,
    this.bottomNavigation,
  });

  final Widget title;
  final Widget? description;
  final Widget body;
  final Widget? bottomNavigation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        persistentFooterAlignment: AlignmentDirectional.bottomCenter,
        bottomNavigationBar:
            bottomNavigation != null ? bottomNavigation! : const SizedBox(),
        appBar: AppBar(
          leading: const Icon(Icons.arrow_back, color: Color(0xFF1E40AF)),
        ),
        body: SafeArea(
          minimum: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              title,
              const SizedBox(height: 8),
              description != null ? description! : const SizedBox(),
              const SizedBox(height: 24),
              SingleChildScrollView(
                child: body,
              )
            ],
          ),
        ));
  }
}
