import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/components/taxes_counter_widget.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class GradientTextButton extends StatelessWidget {
  final IconData? icon;
  final bool? taxesCount;
  final String? description;
  final Function() onPressed;
  final String? iconPath;

  const GradientTextButton({
    super.key,
    this.icon,
    this.description,
    this.iconPath,
    this.taxesCount = false,
    required this.onPressed,
  });

  Widget get _taxesCount {
    if (taxesCount == true) {
      return const TaxesCounterWidget();
    }
    return Container();
  }

  Widget get _selectIcon {
    if (iconPath == null) {
      return Icon(
        icon,
        size: 48.0,
        color: ApplicationColors.backgroundColor,
      );
    }

    return SvgPicture.asset(iconPath ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        elevation: 1,
        padding: const EdgeInsets.all(0.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
      onPressed: onPressed,
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            stops: [0.5, 1.0],
            end: Alignment.topRight,
            begin: Alignment.bottomLeft,
            colors: [
              ApplicationColors.greenMainButton01,
              ApplicationColors.greenMainButton02,
            ],
          ),
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
        child: SizedBox(
          width: 100,
          height: 130,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: _selectIcon,
                    ),
                  ),
                  _taxesCount,
                ],
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Text(description ?? '', style: ApplicationTypography.subtitleLight),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
