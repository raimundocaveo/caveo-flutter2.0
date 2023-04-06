import 'package:flutter/material.dart';

import '../styles/application_colors.dart';

extension WidgetExtension on Widget {
  Widget placeholder({required bool isLoading, double? height}) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 1000),
      child: isLoading
          ? Container(
              height: height,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(4)),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.topRight,
                  colors: [
                    ApplicationColors.lightGrey80.withOpacity(0.5),
                    ApplicationColors.lightGrey80.withOpacity(0.6),
                  ],
                ),
              ),
              child: ShaderMask(
                blendMode: BlendMode.srcOut,
                shaderCallback: (_) {
                  return const LinearGradient(
                    colors: [
                      ApplicationColors.transparent,
                      ApplicationColors.transparent,
                    ],
                  ).createShader(_);
                },
                child: this,
              ),
            )
          : this,
    );
  }

  Widget show(bool show) {
    if (show) return this;

    return const SizedBox.shrink();
  }

  Widget sliverPlaceholder({required bool isLoading, double? height}) {
    if (!isLoading) return this;

    return SliverToBoxAdapter(
      child: Container(
        height: height,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(4)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [
              ApplicationColors.lightGrey80.withOpacity(0.5),
              ApplicationColors.lightGrey80.withOpacity(0.6),
            ],
          ),
        ),
        child: this,
      ),
    );
  }
}
