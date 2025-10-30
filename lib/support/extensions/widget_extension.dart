import 'package:flutter/material.dart';

import '../styles/application_colors.dart';


extension WidgetExtension on Widget {
  Widget placeholder({required bool isLoading, double? height}) {
    if (!isLoading) return this;

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(4)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.topRight,
          colors: [
            ApplicationColors.lightGrey80.withAlpha((0.5 * 255).toInt()),
            ApplicationColors.lightGrey80.withAlpha((0.6 * 255).toInt()),
          ],
        ),
      ),
      child: ShaderMask(
        blendMode: BlendMode.srcOut,
        shaderCallback: (rect) {
          return const LinearGradient(
            colors: [
              ApplicationColors.transparent,
              ApplicationColors.transparent,
            ],
          ).createShader(rect);
        },
        child: this,
      ),
    );
  }

  Widget visibility(bool visible) {
    return visible ? this : const SizedBox.shrink();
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
              ApplicationColors.lightGrey80.withAlpha((0.5 * 255).toInt()),
              ApplicationColors.lightGrey80.withAlpha((0.6 * 255).toInt()),
            ],
          ),
        ),
        child: this,
      ),
    );
  }
}
