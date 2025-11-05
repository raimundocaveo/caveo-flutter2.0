import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../ui/onboarding_help_button.dart';

class PersonalDocumentScaffoldWidget extends StatelessWidget {
  const PersonalDocumentScaffoldWidget({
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
        resizeToAvoidBottomInset: true,
        persistentFooterAlignment: AlignmentDirectional.bottomCenter,
        bottomNavigationBar:
            bottomNavigation != null ? bottomNavigation! : const SizedBox(),
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Tokens.colors.brand.s800,
            ),
            onPressed: () => context.pop(),
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: OnboardingHelpButton(),
            )
          ],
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
