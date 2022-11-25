import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';

class RowCardItem extends StatefulWidget {
  final String title;
  final String? value;
  final String iconPath;
  final Color colorValue;
  final Color accentColor;
  final Function()? onTap;
  final bool isLoading;

  const RowCardItem({
    super.key,
    this.onTap,
    required this.accentColor,
    required this.title,
    required this.value,
    required this.iconPath,
    required this.colorValue,
    required this.isLoading,
  });

  @override
  State<RowCardItem> createState() => _RowCardItemState();
}

class _RowCardItemState extends State<RowCardItem> {
  Color color1 = ApplicationColors.lightGray03;
  Color color2 = ApplicationColors.lightGrey80;

  Color get _selectColor {
    if (widget.accentColor == widget.colorValue) return widget.colorValue.withOpacity(0.12);

    return ApplicationColors.lightGray03;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: _selectWidget(),
    );
  }

  Widget _selectWidget() {
    if (widget.isLoading) {
      return AnimatedContainer(
        duration: const Duration(microseconds: 200),
        onEnd: (() {}),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [ApplicationColors.lightGray03, ApplicationColors.lightGrey80],
          ),
        ),
        height: 115,
        margin: const EdgeInsets.all(8),
      );
    }

    return InkWell(
      splashColor: ApplicationColors.transparent,
      highlightColor: ApplicationColors.transparent,
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecorationApp.decorationCard.copyWith(color: _selectColor),
        height: 115,
        margin: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SvgPicture.asset(widget.iconPath),
            Text(widget.title, style: ApplicationTypography.segoeBold(12, ApplicationColors.darkGray)),
            FittedBox(
              fit: BoxFit.cover,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  widget.value ?? '',
                  style: ApplicationTypography.segoeSemiBold(24, widget.colorValue),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
