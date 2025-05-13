import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'package:flutter/material.dart';

import '../styles/app_colors.dart';

class CustomSegmentedControl<T> extends StatelessWidget {
  final T groupValue;
  final ValueChanged<T?> onValueChanged;
  final Map<T, Widget> children;
  final EdgeInsetsGeometry padding;
  final Color activeBackgroundColor;
  final Color defaultBackgroundColor;
  final Color controlBackgroundColor;
  final Color activeTextColor;
  final Color defaultTextColor;
  final BorderRadiusGeometry activeBorderRadius;
  final BoxDecoration? thumbDecoration;
  final BoxDecoration? decoration;

  const CustomSegmentedControl({
    super.key,
    required this.groupValue,
    required this.onValueChanged,
    required this.children,
    this.padding = const EdgeInsets.all(16.0),
    this.activeBackgroundColor = AppColors.blueHight,
    this.defaultBackgroundColor = AppColors.white,
    this.controlBackgroundColor = AppColors.transparent,
    this.activeBorderRadius = const BorderRadius.all(Radius.circular(40)),
    this.activeTextColor = AppColors.white,
    this.defaultTextColor = AppColors.black,
    this.thumbDecoration,
    this.decoration,
  });

@override
Widget build(BuildContext context) {
  return Padding(
    padding: padding,
    child: SizedBox(
      child: Theme(
        data: ThemeData(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: CustomSlidingSegmentedControl<T>(
          initialValue: groupValue,
          children: children.map((key, child) {
            return MapEntry(
              key,
              Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 0),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: groupValue == key
                          ? AppColors.blueHight
                          : AppColors.baseGreySubtitle,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: DefaultTextStyle(
                    style: TextStyle(
                      color: groupValue == key
                          ? AppColors.blueHight
                          : AppColors.baseGreySubtitle,
                    ),
                    child: child,
                  ),
                ),
              ),
            );
          }),
          decoration: decoration ??
              BoxDecoration(
                color: controlBackgroundColor,
                borderRadius: BorderRadius.circular(8),
              ),
          thumbDecoration: thumbDecoration ??
              BoxDecoration(
                color: AppColors.transparent,
                borderRadius: BorderRadius.circular(40),
              ),
          onValueChanged: onValueChanged,
        ),
      ),
    ),
  );
}
}
