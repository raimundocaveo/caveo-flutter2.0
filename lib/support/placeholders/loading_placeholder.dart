import 'package:flutter/material.dart';

import '../styles/application_colors.dart';

class LoadingPlaceholder extends StatelessWidget {
  final bool isWithScaffold;

  const LoadingPlaceholder({super.key, this.isWithScaffold = false});

  @override
  Widget build(BuildContext context) {
    if (isWithScaffold) {
      return const Scaffold(
        backgroundColor: ApplicationColors.white,
        body: Center(
          child: CircularProgressIndicator(
            color: ApplicationColors.baseBlue01,
          ),
        ),
      );
    }
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
