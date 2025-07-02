import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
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
    this.padding = const EdgeInsets.all(0),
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
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        children: children.entries.map((entry) {
          final isActive = entry.key == groupValue;
          return GestureDetector(
            onTap: () => onValueChanged(entry.key),
            child: Container(
              height: 30,
              margin: EdgeInsets.symmetric(horizontal: Tokens.spacing.s8),
              padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s12),
              decoration: BoxDecoration(
                color: defaultBackgroundColor,
                border: Border.all(
                  color: isActive
                      ? AppColors.blueHight
                      : AppColors.baseGreySubtitle,
                ),
                borderRadius: BorderRadius.circular(Tokens.borderRadius.r999),
              ),
              child: Center(
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: isActive ? activeTextColor : defaultTextColor,
                  ),
                  child: entry.value,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
