import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../styles/application_colors.dart';

class LoadingPlaceholder extends StatelessWidget {
  final bool isWithScaffold;
  final Color? color;

  const LoadingPlaceholder({super.key, this.isWithScaffold = false, this.color});

  @override
  Widget build(BuildContext context) {
    if (isWithScaffold) {
      return Scaffold(
        backgroundColor: ApplicationColors.white,
        body: Center(
          child: CircularProgressIndicator(
            color: color ?? ApplicationColors.baseBlue01,
          ),
        ),
      );
    }
    return Center(
      child: LoadingAnimationWidget.inkDrop(
        size: 40,
        color: color ?? ApplicationColors.baseBlue01,
      ),
    );
  }
}
