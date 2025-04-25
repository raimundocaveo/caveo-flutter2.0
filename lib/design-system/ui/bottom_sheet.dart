import 'package:flutter/material.dart';

class BottomSheetWidget extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final double? height;
  final double? width;
  final double? paddingTop;
  final double? paddingRight;
  final double? paddingLeft;
  final double? paddingBottom;

  const BottomSheetWidget({
    super.key,
    required this.child,
    this.backgroundColor,
    this.height,
    this.width,
    this.paddingTop,
    this.paddingRight,
    this.paddingLeft,
    this.paddingBottom,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Wrap(
        children: [
          Theme(
            data: Theme.of(context).copyWith(
              bottomSheetTheme: BottomSheetThemeData(
                backgroundColor: backgroundColor ?? Colors.white,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                top: paddingTop ?? 32,
                right: paddingRight ?? 16,
                left: paddingLeft ?? 16,
                bottom: paddingBottom ?? 0,
              ),
              child: child,
            ),
          )
        ],
      ),
    );
  }
}

extension BottomSheetWidgetExtension on BottomSheetWidget {
  BottomSheetWidget copyWith({
    Color? backgroundColor,
    double? height,
    double? width,
    double? paddingTop,
    double? paddingRight,
    double? paddingLeft,
    double? paddingBottom,
  }) =>
      BottomSheetWidget(
        backgroundColor: backgroundColor,
        height: height,
        width: width,
        paddingTop: paddingTop,
        paddingRight: paddingRight,
        paddingLeft: paddingLeft,
        paddingBottom: paddingBottom,
        child: child,
      );
}
